#============================#
#  ALEXBELGIUM'S DOCKERFILE  #
#============================#
#           _.------.
#       _.-`    ('>.-`"""-.
# '.--'`       _'`   _ .--.)
#    -'         '-.-';`   `
#    ' -      _.'  ``'--.
#        '---`    .-'""`
#               /`
#=== Home Assistant Addon ===#

#################
# 1 Build Image #
#################

ARG BUILD_FROM
ARG BUILD_VERSION
FROM tritruongtr/zoneminder:latest

##################
# 2 Modify Image #
##################

# Set S6 wait time
ENV S6_CMD_WAIT_FOR_SERVICES=1 \
    S6_CMD_WAIT_FOR_SERVICES_MAXTIME=0 \
    S6_SERVICES_GRACETIME=0

# Record in the add-on config folder: the upstream path is a volume that is deleted with the container.
# It is set in the config file, in the default storage of a new database, and in an existing database
RUN sed -i 's|/var/cache/zoneminder/events|/config/addons_config/zoneminder/events|g' /etc/zm/conf.d/01-system-paths.conf /usr/share/zoneminder/db/zm_create.sql \
    && sed -i "/^start_zoneminder () {/a [ \"\$remoteDB\" -eq 1 ] || mysql -u root zm -e \"UPDATE Storage SET Path='/config/addons_config/zoneminder/events' WHERE Path='/var/cache/zoneminder/events';\"" /usr/local/bin/entrypoint.sh \
    && grep -q '^ZM_DIR_EVENTS=/config/addons_config/zoneminder/events$' /etc/zm/conf.d/01-system-paths.conf \
    && grep -q "'/config/addons_config/zoneminder/events', 'Default'" /usr/share/zoneminder/db/zm_create.sql \
    && grep -q 'UPDATE Storage SET' /usr/local/bin/entrypoint.sh

# Change config location
# hadolint ignore=DL4006
RUN sed -i 's|/etc/zm.conf|/config/addons_config/zoneminder/zm.conf|g' /usr/local/bin/entrypoint.sh \
    && sed -i 's|ZM_PATH_CONF=/config|ZM_PATH_CONF=/config/addons_config/zoneminder/zm.conf|g' /etc/zm/zm.conf \
    && sed -i 's|/var/lib/mysql|/config/addons_config/zoneminder/mysql|g' /usr/local/bin/entrypoint.sh \
    && grep -rl '/var/lib/mysql' /etc | xargs sed -i 's|/var/lib/mysql|/config/addons_config/zoneminder/mysql|g' \
    # try without insecure
    && sed -i "s_mysqld --initialize-insecure --user=mysql --datadir=/var/lib/mysql/_mysqld --initialize-insecure --user=mysql --datadir=/var/lib/mysql/ || { bashio::log.warning \"Warning, please note the password if first initialization\"; mysqld --user=mysql --datadir=/var/lib/mysql/; }_g" /usr/local/bin/entrypoint.sh

##################
# 3 Install apps #
##################

# Copy local files
COPY rootfs/ /
RUN find . -type f \( -name "*.sh" -o -name "run" -o -name "finish" \) -print -exec chmod +x {} \;

# Uses /bin for compatibility purposes
# hadolint ignore=DL4005
RUN if [ ! -f /bin/sh ] && [ -f /usr/bin/sh ]; then ln -s /usr/bin/sh /bin/sh; fi && \
    if [ ! -f /bin/bash ] && [ -f /usr/bin/bash ]; then ln -s /usr/bin/bash /bin/bash; fi

# Modules
ARG MODULES="00-banner.sh 01-custom_script.sh"

# Automatic modules download
COPY ha_automodules.sh /ha_automodules.sh
RUN chmod 744 /ha_automodules.sh && /ha_automodules.sh "$MODULES" && rm /ha_automodules.sh

# Manual apps
ENV PACKAGES=""

# Automatic apps & bashio
COPY ha_autoapps.sh /ha_autoapps.sh
RUN sed -i "/chmod 755/a sed -i 's|micro||g' /ha_automatic_packages.sh" /ha_autoapps.sh
RUN chmod 744 /ha_autoapps.sh && /ha_autoapps.sh "$PACKAGES" && rm /ha_autoapps.sh

# The base image has bash 4.4, but bashio starts scripts through BASH_ARGV0, which needs bash 5:
# source the script directly instead. The build fails if that did not work
# hadolint ignore=SC2016
RUN sed -i -e 's/^BASH_ARGV0=/__BASHIO_SCRIPT=/' -e 's/^source "$0"/source "$__BASHIO_SCRIPT"/' /usr/lib/bashio/bashio && \
    echo 'command -v bashio::config' > /tmp/bashio_test && \
    /usr/bin/bashio /tmp/bashio_test && \
    rm /tmp/bashio_test

################
# 4 Entrypoint #
################

# Add entrypoint
ENV S6_STAGE2_HOOK=/ha_entrypoint.sh
COPY ha_entrypoint.sh /ha_entrypoint.sh
RUN chmod 777 /ha_entrypoint.sh

# Install bashio
COPY bashio-standalone.sh /usr/local/lib/bashio-standalone.sh
RUN chmod 0755 /usr/local/lib/bashio-standalone.sh

ENTRYPOINT [ "/usr/bin/env" ]
CMD [ "/ha_entrypoint.sh" ]

############
# 5 Labels #
############

ARG BUILD_ARCH
ARG BUILD_DATE
ARG BUILD_DESCRIPTION
ARG BUILD_NAME
ARG BUILD_REF
ARG BUILD_REPOSITORY
ARG BUILD_VERSION
ENV BUILD_VERSION="${BUILD_VERSION}"
LABEL \
    io.hass.name="${BUILD_NAME}" \
    io.hass.description="${BUILD_DESCRIPTION}" \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.type="addon" \
    io.hass.version=${BUILD_VERSION} \
    maintainer="alexbelgium (https://github.com/alexbelgium)" \
    org.opencontainers.image.title="${BUILD_NAME}" \
    org.opencontainers.image.description="${BUILD_DESCRIPTION}" \
    org.opencontainers.image.vendor="Home Assistant Add-ons" \
    org.opencontainers.image.authors="alexbelgium (https://github.com/alexbelgium)" \
    org.opencontainers.image.licenses="MIT" \
    org.opencontainers.image.url="https://github.com/alexbelgium" \
    org.opencontainers.image.source="https://github.com/${BUILD_REPOSITORY}" \
    org.opencontainers.image.documentation="https://github.com/${BUILD_REPOSITORY}/blob/main/README.md" \
    org.opencontainers.image.created=${BUILD_DATE} \
    org.opencontainers.image.revision=${BUILD_REF} \
    org.opencontainers.image.version=${BUILD_VERSION}

####################
# 6 HealthcheckNOT #
####################
