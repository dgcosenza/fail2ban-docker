# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG FAIL2BAN_VERSION=1.1.1
ARG FAIL2BAN_DEB_URL=https://github.com/fail2ban/fail2ban/releases/download/1.1.1/fail2ban_1.1.1-1.upstream2_all.deb
ARG FAIL2BAN_DEB_SHA256=3510ee97a0a3cfdf4c1d7dcaeb15a36a1f7aaf6a488f18373c97561c55754019

FROM ${DEBIAN_BASE} AS runtime-root

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG FAIL2BAN_VERSION
ARG FAIL2BAN_DEB_URL
ARG FAIL2BAN_DEB_SHA256
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/fail2ban-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        ipset \
        iptables \
        nftables \
        python3 \
        python3-pyinotify \
        python3-systemd \
        tini \
        tzdata \
        whois \
    && curl -fsSL --retry 5 --retry-all-errors --retry-delay 3 -o /tmp/fail2ban.deb "${FAIL2BAN_DEB_URL}" \
    && echo "${FAIL2BAN_DEB_SHA256}  /tmp/fail2ban.deb" | sha256sum -c - \
    && apt-get install -y --no-install-recommends /tmp/fail2ban.deb \
    && rm -f /tmp/fail2ban.deb \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /data/db /data/jail.d /data/filter.d /data/action.d /var/run/fail2ban

COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/fail2ban-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/fail2ban-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG FAIL2BAN_VERSION
ARG FAIL2BAN_DEB_URL
ARG FAIL2BAN_DEB_SHA256
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/fail2ban-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    F2B_LOG_LEVEL=INFO \
    F2B_LOG_TARGET=STDOUT \
    F2B_DB_PURGE_AGE=1d \
    F2B_MAX_RETRY=5 \
    F2B_FIND_TIME=10m \
    F2B_BAN_TIME=10m \
    F2B_IPTABLES_CHAIN=DOCKER-USER \
    F2B_IPTABLES_MODE=nftables

VOLUME ["/data"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/fail2ban-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/fail2ban-entrypoint"]

LABEL org.opencontainers.image.title="Fail2ban (Debian 13)" \
      org.opencontainers.image.description="Hardened multi-arch Fail2ban intrusion prevention container on Debian 13 (trixie-slim) using official upstream releases, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/fail2ban" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${FAIL2BAN_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.fail2ban.upstream_version="${FAIL2BAN_VERSION}"
