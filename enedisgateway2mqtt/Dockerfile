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

ARG BUILD_UPSTREAM="2.63.4"
# Static files, identical on every arch: build them natively instead of under QEMU
FROM --platform=$BUILDPLATFORM node:20-alpine AS web
ARG BUILD_UPSTREAM

RUN apk add --no-cache curl patch
WORKDIR /src
COPY patches/ /tmp/patches/
# The contribute link moved into a component in 2.61.0. Rewrite the literal
# URL wherever it lives, without changing the new external gateway link or
# upstream tests.
RUN curl -fsSL "https://codeload.github.com/MyElectricalData/myelectricaldata_new/tar.gz/refs/tags/${BUILD_UPSTREAM}" -o /tmp/web.tar.gz && \
    tar -xzf /tmp/web.tar.gz --strip-components=1 "myelectricaldata_new-${BUILD_UPSTREAM}/apps" && \
    patch -p1 --fuzz=0 < /tmp/patches/ingress.patch && \
    find apps/web/src -type f -name '*.tsx' -not -name '*.test.tsx' -not -path '*/__tests__/*' -exec sed -i 's|href="/contribute"|href="./contribute"|g' {} +

WORKDIR /src/apps/web
RUN npm ci && npm run build -- --base=./

FROM ghcr.io/myelectricaldata/myelectricaldata_new/client:${BUILD_UPSTREAM}

# The upstream default database is outside /data and would be lost with the container
ENV VITE_API_BASE_URL=./api \
    DATABASE_URL=sqlite+aiosqlite:////data/myelectricaldata.db \
    VITE_DEFAULT_MQTT_BROKER=core-mosquitto \
    VITE_DEFAULT_HA_URL=http://homeassistant:8123

RUN rm -rf /usr/share/nginx/html
COPY --from=web /src/apps/web/dist/ /usr/share/nginx/html/

##################
# 3 Install apps #
##################

COPY rootfs/ /
RUN find /etc/cont-init.d /etc/services.d -type f \( -name "*.sh" -o -name "run" \) -exec chmod +x {} \;

# Modules
ARG MODULES="00-banner.sh 01-custom_script.sh 00-global_var.sh"
COPY ha_automodules.sh /ha_automodules.sh
RUN chmod 744 /ha_automodules.sh && /ha_automodules.sh "$MODULES" && \
    rm /ha_automodules.sh /etc/cont-init.d/01-config_yaml.sh

# Automatic apps & bashio
ENV PACKAGES=""
COPY ha_autoapps.sh /ha_autoapps.sh
RUN chmod 744 /ha_autoapps.sh && /ha_autoapps.sh "$PACKAGES" && rm /ha_autoapps.sh

# Serve direct requests on the add-on port and resolve assets on SPA routes.
RUN conf=/etc/nginx/conf.d/default.conf && \
    listen='^[[:space:]]*listen[[:space:]]\+80;[[:space:]]*$' && \
    grep -q "$listen" "$conf" && \
    sed -i \
        -e "/$listen/a\    sub_filter '<head>' '<head><base href=\"/\">';" \
        -e "s/$listen/    listen 8100;\n    listen [::]:8100;\n    access_log off;/" "$conf"

################
# 4 Entrypoint #
################

COPY ha_entrypoint.sh /ha_entrypoint.sh
RUN chmod 0755 /ha_entrypoint.sh
ENTRYPOINT [ "/usr/bin/env" ]
CMD ["/ha_entrypoint.sh"]
VOLUME ["/data"]

COPY bashio-standalone.sh /usr/local/lib/bashio-standalone.sh
RUN chmod 0755 /usr/local/lib/bashio-standalone.sh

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

HEALTHCHECK \
    --interval=30s \
    --retries=5 \
    --start-period=60s \
    --timeout=10s \
    CMD curl -fsS http://127.0.0.1:8100/ >/dev/null && \
        curl -fsS http://127.0.0.1:8000/ping >/dev/null
