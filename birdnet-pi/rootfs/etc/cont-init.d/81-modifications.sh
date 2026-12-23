#!/command/with-contenv bashio
# shellcheck shell=bash disable=SC2016
set -e

##################
# ALLOW RESTARTS #
##################

if [[ "${BASH_SOURCE[0]}" == /etc/cont-init.d/* ]]; then
    mkdir -p /etc/scripts-init
    sed -i "s|/etc/cont-init.d|/etc/scripts-init|g" /ha_entrypoint.sh
    sed -i "/ rm/d" /ha_entrypoint.sh
    cp "${BASH_SOURCE[0]}" /etc/scripts-init/
fi

################
# MODIFY WEBUI #
################

bashio::log.info "Adapting webui"

# HA specific elements
######################

if bashio::supervisor.ping 2> /dev/null; then
    # Remove services tab from webui
    echo "... removing System Controls from webui as should be used from HA"
    sed -i '/>System Controls/d' "$HOME/BirdNET-Pi/homepage/views.php"

    # Remove pulseaudio
    echo "... disabling pulseaudio as managed by HomeAssistant"
    grep -srl "pulseaudio --start" "$HOME/BirdNET-Pi/scripts" | while read -r file; do
        sed -i "s|! pulseaudio --check|pulseaudio --check|g" "$file"
    done

    # Check if port 80 is correctly configured
    if [ -n "$(bashio::app.port "80")" ] && [ "$(bashio::app.port "80")" != 80 ]; then
        bashio::log.fatal "The port 80 is enabled, but should still be 80 if you want automatic SSL certificates generation to work."
    fi
fi

# General elements
##################

# Avoid updates
echo "... modifying the config to silence update indicators"
# Remove if two lines
if [ "$(grep -c '^SILENCE_UPDATE_INDICATOR' /config/birdnet.conf)" -ge 2 ]; then
    awk '/^SILENCE_UPDATE_INDICATOR/ { if (++n == 2) next } { print }' /config/birdnet.conf > /config/birdnet.conf.tmp && mv /config/birdnet.conf.tmp /config/birdnet.conf
fi
sed -i "/^SILENCE_UPDATE_INDICATOR/c SILENCE_UPDATE_INDICATOR=1" /config/birdnet.conf
sed -i 's/"\.\$updatediv\.\"//g' "$HOME"/BirdNET-Pi/homepage/views.php

# Correct language labels according to birdnet.conf
echo "... adapting labels according to birdnet.conf"
if grep -q '^DATABASE_LANG=' /config/birdnet.conf; then
    export "$(grep -m1 '^DATABASE_LANG=' /config/birdnet.conf)"
    bashio::log.info "Setting language to ${DATABASE_LANG:-en}"
else
    bashio::log.warning "DATABASE_LANG not found in configuration. Using default labels."
fi
/./"$HOME"/BirdNET-Pi/scripts/install_language_label.sh

# Remove Ram drive option from webui
echo "... removing Ram drive from webui as it is handled from HA"
if grep -q "Ram drive" "$HOME/BirdNET-Pi/scripts/service_controls.php"; then
    sed -i '/Ram drive/{n;s/center"/center" style="display: none;"/;}' "$HOME/BirdNET-Pi/scripts/service_controls.php"
    sed -i '/Ram drive/d' "$HOME/BirdNET-Pi/scripts/service_controls.php"
fi

# Allow symlinks
echo "... ensuring symlinks work"
for files in "$HOME"/BirdNET-Pi/scripts/*.sh; do
    sed -i "s|find |find -L |g" "$files"
    sed -i "s|find -L -L |find -L |g" "$files"
done

# Correct services to start as user pi
echo "... updating services to start as user pi"
if ! grep -q "/usr/bin/sudo" "$HOME/BirdNET-Pi/templates/birdnet_analysis.service"; then
    while IFS= read -r file; do
        if [[ "$(basename "$file")" != "birdnet_log.service" ]]; then
            sed -i "s|ExecStart=|ExecStart=/usr/bin/sudo -u pi |g" "$file"
        fi
    done < <(find "$HOME/BirdNET-Pi/templates/" -name "*net*.service" -print)
fi

# Allow pulseaudio system
echo "... allow pulseaudio as root as backup"
sed -i 's#pulseaudio --start#pulseaudio --start || pulseaudio --system#g' "$HOME"/BirdNET-Pi/scripts/birdnet_recording.sh

# Back off the recording retry loop
# loop_ffmpeg() retries a failed ffmpeg after a fixed "sleep 1". When the audio
# source is unreachable ffmpeg exits immediately ("No route to host"), so that is
# one ffmpeg start per second for as long as the source is down - enough to keep
# a 2-core host at 100% CPU. Grow the delay 1s -> 64s instead, and reset it once
# ffmpeg has managed to run for more than 2 minutes, so a healthy stream that
# hiccups is still picked up straight away. The sleep only runs when ffmpeg
# fails, so a working source is unaffected.
RECORDING_SCRIPT="$HOME/BirdNET-Pi/scripts/birdnet_recording.sh"
if grep -q '^[[:space:]]*sleep 1$' "$RECORDING_SCRIPT"; then
    echo "... backing off the recording retry loop"
    sed 's|^\([[:space:]]*\)sleep 1$|\1RETRY_DELAY=$(( SECONDS - ${RETRY_LAST:-0} > 120 ? 1 : ${RETRY_DELAY:-1} ))\n\1sleep "$RETRY_DELAY"\n\1RETRY_LAST=$SECONDS\n\1RETRY_DELAY=$(( RETRY_DELAY < 64 ? RETRY_DELAY * 2 : 64 ))|' \
        "$RECORDING_SCRIPT" > "$RECORDING_SCRIPT.backoff"
    # Only keep the patched script if it still parses, a broken recording script
    # would take down recording altogether
    if bash -n "$RECORDING_SCRIPT.backoff"; then
        chown --reference="$RECORDING_SCRIPT" "$RECORDING_SCRIPT.backoff"
        chmod --reference="$RECORDING_SCRIPT" "$RECORDING_SCRIPT.backoff"
        mv "$RECORDING_SCRIPT.backoff" "$RECORDING_SCRIPT"
    else
        rm -f "$RECORDING_SCRIPT.backoff"
        bashio::log.warning "Could not add a backoff to the recording retry loop, leaving it unchanged"
    fi
fi

# Clear leftovers of the previous run when restarting the services
# The systemctl replacement has no cgroups: it only stops the processes it can
# still trace back to a living main process. If that one died first, its
# children (loop_ffmpeg shells, ffmpeg, arecord) survive, and every restart adds
# a second daily_plot.py or recording loop next to them. The [x] brackets keep
# the pattern from matching the sudo/pkill command line itself.
RESTART_SCRIPT="$HOME/BirdNET-Pi/scripts/restart_services.sh"
if ! grep -qF '[d]aily_plot' "$RESTART_SCRIPT"; then
    echo "... clearing leftover processes on service restarts"
    sed -i '/systemctl stop birdnet_recording.service/a sudo pkill -f "[d]aily_plot.py --daemon|/usr/local/bin/[b]irdnet_recording.sh|[f]fmpeg .*StreamData/.*wav|[a]record .*StreamData/.*wav" || true' "$RESTART_SCRIPT"
fi

# Redraw the daily charts only when there is something new
# daily_plot.py redraws every 2 minutes, day and night. Skip the round when the
# database file did not change; the hour is part of the check because the charts
# highlight the current one.
DAILY_PLOT="$HOME/BirdNET-Pi/scripts/daily_plot.py"
if ! grep -q "st_mtime" "$DAILY_PLOT"; then
    echo "... redrawing the daily charts only when the database changed"
    sed -i '/^def main(daemon, sleep_m):/,/^    while True:/{
/^    while True:/{
i\    drawn = None
a\        state = (os.stat(DB_PATH).st_mtime, datetime.now().hour)\n        if daemon and state == drawn:\n            sleep(60 * sleep_m)\n            continue\n        drawn = state
}
}' "$DAILY_PLOT"
fi

# Send services log to container logs
echo "... redirecting services logs to container logs"
while IFS= read -r file; do
    sed -i "/StandardError/d" "$file"
    sed -i "/StandardOutput/d" "$file"
    sed -i "/\[Service/a StandardError=append:/proc/1/fd/1" "$file"
    sed -i "/\[Service/a StandardOutput=append:/proc/1/fd/1" "$file"
done < <(find "$HOME/BirdNET-Pi/templates/" -name "*.service" -print)

# Preencode API key
if [[ -f "$HOME/BirdNET-Pi/scripts/common.php" ]] && ! grep -q "221160312" "$HOME/BirdNET-Pi/scripts/common.php"; then
    sed -i "/return \$_SESSION\['my_config'\];/i\ \ \ \ if (isset(\$_SESSION\['my_config'\]) \&\& empty(\$_SESSION\['my_config'\]\['FLICKR_API_KEY'\])) {\n\ \ \ \ \ \ \ \ \$_SESSION\['my_config'\]\['FLICKR_API_KEY'\] = \"221160312e1c22\";\n\ \ \ \ }" "$HOME"/BirdNET-Pi/scripts/common.php
    sed -i "s|e1c22|e1c22ec60ecf336951b0e77|g" "$HOME"/BirdNET-Pi/scripts/common.php
fi

# Correct log services to show /proc/1/fd/1
echo "... redirecting birdnet_log service output to /logs"
sed -i "/User=pi/d" "$HOME/BirdNET-Pi/templates/birdnet_log.service"
sed -i "s|birdnet_log.sh|cat /proc/1/fd/1|g" "$HOME/BirdNET-Pi/templates/birdnet_log.service"

# Correct backup script
if [[ -f "$HOME/BirdNET-Pi/scripts/backup_data.sh" ]]; then
    echo "... correct backup script"
    sed -i "/PHP_SERVICE=/c PHP_SERVICE=\$(systemctl list-unit-files -t service --no-pager | grep 'php' | grep 'fpm' | awk '{print \$1}')" "$HOME/BirdNET-Pi/scripts/backup_data.sh"
fi

# Caddyfile modifications
echo "... modifying Caddyfile configurations"
caddy fmt --overwrite /etc/caddy/Caddyfile
#Change port to leave 80 free for certificate requests
if ! grep -q "http://:8081" /etc/caddy/Caddyfile; then
    sed -i "s|http://|http://:8081|g" /etc/caddy/Caddyfile
    sed -i "s|http://|http://:8081|g" "$HOME/BirdNET-Pi/scripts/update_caddyfile.sh"
    if [ -f /etc/caddy/Caddyfile.original ]; then
        rm /etc/caddy/Caddyfile.original
    fi
fi
# Fix weekly report
sed -i 's|localhost|localhost:8081|g' "$HOME/BirdNET-Pi/scripts/weekly_report.sh"

# Correct webui paths
echo "... correcting webui paths"
if ! grep -q "/stats/" "$HOME/BirdNET-Pi/homepage/views.php"; then
    sed -i "s|/stats|/stats/|g" "$HOME/BirdNET-Pi/homepage/views.php"
    sed -i "s|/log|/log/|g" "$HOME/BirdNET-Pi/homepage/views.php"
fi

# Correct systemctl path
if [ -f /helpers/systemctl ] && [ -f /helpers/journalctl ]; then
    echo "... updating systemctl and journalctl"
    cp -rf /helpers/systemctl /bin/systemctl
    cp -rf /helpers/journalctl /bin/journalctl
    chown pi:pi /bin/systemctl /bin/journalctl
    chmod a+x /bin/systemctl /bin/journalctl
fi

# Allow reverse proxy for streamlit
echo "... allow reverse proxy for streamlit"
sed -i "s|plotly_streamlit.py --browser.gatherUsageStats|plotly_streamlit.py --server.enableXsrfProtection=false --server.enableCORS=false --browser.gatherUsageStats|g" "$HOME/BirdNET-Pi/templates/birdnet_stats.service"

# Clean saved mp3 files
if [[ -f "$HOME/BirdNET-Pi/scripts/utils/reporting.py" ]]; then
    echo "... add highpass and lowpass to sox extracts"
    sed -i "s|f'={stop}']|f'={stop}', 'highpass', '250']|g" "$HOME/BirdNET-Pi/scripts/utils/reporting.py"
fi

# Correct timedatectl path
echo "... updating timedatectl path"
if [[ -f /helpers/timedatectl ]]; then
    mv /helpers/timedatectl /usr/bin/timedatectl
    chown pi:pi /usr/bin/timedatectl
    chmod a+x /usr/bin/timedatectl
fi

# Set RECS_DIR
echo "... setting RECS_DIR to /tmp"
grep -rl "RECS_DIR" "$HOME" --exclude="*.php" | while read -r file; do
    sed -i "s|conf\['RECS_DIR'\]|'/tmp'|g" "$file"
    sed -i "s|\$RECS_DIR|/tmp|g" "$file"
    sed -i "s|\${RECS_DIR}|/tmp|g" "$file"
    sed -i "/^RECS_DIR=/c RECS_DIR=/tmp" "$file"
    sed -i "/^\$RECS_DIR=/c \$RECS_DIR=/tmp" "$file"
done
mkdir -p /tmp
