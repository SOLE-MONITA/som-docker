# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
FROM amazonlinux:2023 AS builder

ARG SOM_VERSION
ARG SOM_TAG_REVISION
ARG SOM_UI_REVISION
ARG INSTALL_DIR=/usr/share/som-dashboard
ARG TARGETARCH
ARG som_dashboard_url_amd64_rpm
ARG som_dashboard_url_arm64_rpm
ARG som_certs_tool
ARG som_config_yml

# Update and install dependencies
RUN URL_VAR="som_dashboard_url_${TARGETARCH}_rpm" && \
    dashboard_url="${!URL_VAR}" && \
    dnf install curl-minimal libcap openssl -y && \
    curl -o /som-dashboard.rpm "${dashboard_url}" && \
    dnf install /som-dashboard.rpm -y && \
    rm -rf /som-dashboard.rpm && \
    dnf clean all

# Create and set permissions to data directories
RUN mkdir -p $INSTALL_DIR/data/som && chmod -R 775 $INSTALL_DIR/data/som
RUN mkdir -p $INSTALL_DIR/data/som/config && chmod -R 775 $INSTALL_DIR/data/som/config
RUN mkdir -p $INSTALL_DIR/data/som/logs && chmod -R 775 $INSTALL_DIR/data/som/logs
RUN setcap 'cap_net_bind_service=-ep' /usr/share/som-dashboard/node/bin/node
RUN setcap 'cap_net_bind_service=-ep' /usr/share/som-dashboard/node/fallback/bin/node

# Generate certificates
COPY config/config.sh .
RUN bash config.sh

################################################################################
# Build stage 1 (the current Som dashboard image):
#
# Copy som-dashboard from stage 0
# Add entrypoint
# Add som_app_config
################################################################################
FROM amazonlinux:2023

# Set environment variables
ENV USER="som-dashboard" \
    GROUP="som-dashboard" \
    NAME="som-dashboard" \
    INSTALL_DIR="/usr/share/som-dashboard" \
    PATTERN="" \
    CHECKS_PATTERN="" \
    CHECKS_TEMPLATE="" \
    CHECKS_API="" \
    CHECKS_SETUP="" \
    APP_TIMEOUT="" \
    API_SELECTOR="" \
    IP_SELECTOR="" \
    IP_IGNORE="" \
    SOM_MONITORING_ENABLED="" \
    SOM_MONITORING_FREQUENCY="" \
    SOM_MONITORING_SHARDS="" \
    SOM_MONITORING_REPLICAS=""

# Copy and set permissions to scripts
COPY config/entrypoint.sh /
COPY config/som_app_config.sh /

# Update and install dependencies
RUN yum install shadow-utils -y && \
    yum clean all && \
    getent group $GROUP || groupadd -r -g 1000 $GROUP && \
    useradd --system \
            --uid 1000 \
            --no-create-home \
            --home-dir $INSTALL_DIR \
            --gid $GROUP \
            --shell /sbin/nologin \
            --comment "$USER user" \
            $USER && \
    chmod 700 /entrypoint.sh && \
    chmod 700 /som_app_config.sh && \
    mkdir -p $INSTALL_DIR && \
    chown 1000:1000 $INSTALL_DIR && \
    chown 1000:1000 /*.sh && \
    mkdir -p /usr/share/som-dashboard/plugins/som/public/assets/custom

# Copy Install dir from builder to current image
COPY --from=builder --chown=1000:1000 $INSTALL_DIR $INSTALL_DIR

# Set workdir and user
WORKDIR $INSTALL_DIR
USER som-dashboard

# Services ports
EXPOSE 443

ENTRYPOINT [ "/entrypoint.sh" ]
