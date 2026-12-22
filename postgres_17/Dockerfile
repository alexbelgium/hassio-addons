# syntax=docker/dockerfile:1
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
ARG BUILD_UPSTREAM="18-vectorchord1.5.0-pgvector0.8.7"

# Older PostgreSQL majors, from the images of the same upstream release: the same VectorChord
# and pgvector as the final image, which is what lets their clusters be upgraded, and served
# as they are when an upgrade fails. The part of the tag after the major is shared
FROM ${BUILD_FROM}:15-${BUILD_UPSTREAM#*-} AS pg15
FROM ${BUILD_FROM}:17-${BUILD_UPSTREAM#*-} AS pg17

FROM ${BUILD_FROM}:${BUILD_UPSTREAM}

##################
# 2 Modify Image #
##################

# Set S6 wait time
ENV S6_CMD_WAIT_FOR_SERVICES=1 \
    S6_CMD_WAIT_FOR_SERVICES_MAXTIME=0 \
    S6_SERVICES_GRACETIME=0


##################
# 3 Install apps #
##################

# Older PostgreSQL majors
COPY --from=pg15 /usr/lib/postgresql/15 /usr/lib/postgresql/15
COPY --from=pg15 /usr/share/postgresql/15 /usr/share/postgresql/15
COPY --from=pg17 /usr/lib/postgresql/17 /usr/lib/postgresql/17
COPY --from=pg17 /usr/share/postgresql/17 /usr/share/postgresql/17

# Add rootfs
COPY rootfs/ /
RUN find . -type f \( -name "*.sh" -o -name "run" -o -name "finish" \) -print -exec chmod +x {} \;

# Upgrade a cluster from every older major shipped above, with the script the add-on runs at
# startup: an upstream image whose pieces do not fit together fails the build
# hadolint ignore=DL3059
RUN /usr/local/bin/pg_upgrade_selftest.sh

# Uses /bin for compatibility purposes
# hadolint ignore=DL4005
RUN if [ ! -f /bin/sh ] && [ -f /usr/bin/sh ]; then ln -s /usr/bin/sh /bin/sh; fi && \
    if [ ! -f /bin/bash ] && [ -f /usr/bin/bash ]; then ln -s /usr/bin/bash /bin/bash; fi

# Modules
ARG MODULES="00-banner.sh 01-custom_script.sh 00-global_var.sh"

# Automatic modules download
COPY ha_automodules.sh /ha_automodules.sh
RUN chmod 744 /ha_automodules.sh && /ha_automodules.sh "$MODULES" && rm /ha_automodules.sh

# Manual apps
ENV PACKAGES=""

# Automatic apps & bashio
COPY ha_autoapps.sh /ha_autoapps.sh
RUN chmod 744 /ha_autoapps.sh && /ha_autoapps.sh "$PACKAGES" && rm /ha_autoapps.sh

# The Immich add-on of this repository refuses to start against a PostgreSQL or VectorChord
# outside the range it declares: an image outside it fails here instead (needs curl, from above)
RUN /usr/local/bin/pg_immich_gate.sh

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

# Stop the selected cluster with its own PostgreSQL major, including a failed upgrade fallback.
RUN sed -i "/Termination signal received/a /usr/local/bin/pg_stop.sh" /ha_entrypoint.sh && \
    sed -i '/^    run_one_script "\$SCRIPTS"$/i\    if [ "$SCRIPTS" = /etc/cont-init.d/99-run.sh ]; then rm -f /run/postgres-ready /run/postgres-active-data; fi' /ha_entrypoint.sh && \
    sed -i '/^    run_one_script "\$SCRIPTS"$/a\    if [ "$SCRIPTS" = /etc/cont-init.d/99-run.sh ] \&\& [ ! -f /run/postgres-ready ]; then /usr/local/bin/pg_stop.sh || true; exit 1; fi' /ha_entrypoint.sh && \
    sed -i '/^  sed -i .*1a exit 0/i\  [ "$script" != /etc/cont-init.d/99-run.sh ] || return 0' /ha_entrypoint.sh && \
    grep -Fq 'then /usr/local/bin/pg_stop.sh || true; exit 1; fi' /ha_entrypoint.sh

WORKDIR /config
ENTRYPOINT [ "/usr/bin/env" ]
CMD [ "/ha_entrypoint.sh" ]
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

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

#################
# 6 Healthcheck #
#################

ENV HEALTH_PORT="" \
    HEALTH_URL=""
HEALTHCHECK \
    --interval=30s \
    --retries=5 \
    --start-period=90s \
    --timeout=25s \
    CMD /usr/local/bin/healthcheck.sh
