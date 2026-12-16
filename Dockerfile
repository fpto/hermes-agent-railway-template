FROM nousresearch/hermes-agent:v1.0.5@sha256:26b503759c276c8cfee55026e47d3153226f9c82ee6d5eec9c6be4ec4e79588a

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        tigervnc-standalone-server \
        xfce4-panel \
        xfwm4 \
        xfdesktop4 \
        xfce4-settings \
        xfce4-terminal \
        dbus-x11 \
        x11-xserver-utils \
        x11-utils \
        x11-xkb-utils \
        xauth \
        fonts-dejavu-core \
    && command -v Xtigervnc xfce4-panel xfwm4 xfdesktop xfsettingsd \
    && rm -rf /var/lib/apt/lists/*

COPY patches/slack-profile-status.patch /tmp/slack-profile-status.patch
RUN cd /opt/hermes && git apply -C1 /tmp/slack-profile-status.patch && rm /tmp/slack-profile-status.patch

COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/hermes-railway-entrypoint

ENV HERMES_HOME=/data/.hermes \
    HERMES_WRITE_SAFE_ROOT=/data/.hermes \
    HERMES_LAZY_INSTALL_TARGET=/data/.hermes/lazy-packages \
    HERMES_DASHBOARD=1 \
    HERMES_DASHBOARD_HOST=0.0.0.0 \
    HERMES_GATEWAY_BOOTSTRAP_STATE=running

ENTRYPOINT ["/usr/local/bin/hermes-railway-entrypoint"]
CMD ["gateway", "run"]
