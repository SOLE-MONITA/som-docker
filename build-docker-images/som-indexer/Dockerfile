# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
FROM amazonlinux:2023 AS builder

ARG SOM_VERSION
ARG SOM_TAG_REVISION
ARG TARGETARCH
ARG som_indexer_url_amd64_rpm
ARG som_indexer_url_arm64_rpm
ARG som_certs_tool
ARG som_config_yml

COPY config/config.sh .

RUN URL_VAR="som_indexer_url_${TARGETARCH}_rpm" && \
    indexer_url="${!URL_VAR}" && \
    dnf install curl-minimal openssl xz tar findutils shadow-utils -y &&\
    curl -o /som-indexer.rpm "${indexer_url}" && \
    dnf install /som-indexer.rpm -y && \
    rm -rf /som-indexer.rpm && \
    dnf clean all && \
    bash config.sh

################################################################################
# Build stage 1 (the actual Som indexer image):
#
# Copy som-indexer from stage 0
# Add entrypoint
################################################################################
FROM amazonlinux:2023

ENV USER="som-indexer" \
    GROUP="som-indexer" \
    NAME="som-indexer" \
    INSTALL_DIR="/usr/share/som-indexer"


COPY config/entrypoint.sh /
COPY config/securityadmin.sh /

RUN yum install curl-minimal shadow-utils findutils hostname -y && \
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
    chmod 700 /entrypoint.sh && chmod 700 /securityadmin.sh && \
    mkdir -p $INSTALL_DIR && \
    chown 1000:1000 $INSTALL_DIR && \
    chown 1000:1000 /*.sh && \
    mkdir -p /var/lib/som-indexer && chown 1000:1000 /var/lib/som-indexer && \
    mkdir -p $INSTALL_DIR/logs && chown 1000:1000 $INSTALL_DIR/logs && \
    mkdir -p /run/som-indexer && chown 1000:1000 /run/som-indexer && \
    mkdir -p /var/log/som-indexer && chown 1000:1000 /var/log/som-indexer    

COPY --from=builder --chown=1000:1000 $INSTALL_DIR $INSTALL_DIR

RUN chmod 700 $INSTALL_DIR && \
    chmod 700 $INSTALL_DIR/config && \
    chmod 600 $INSTALL_DIR/config/jvm.options && \
    chmod 600 $INSTALL_DIR/config/opensearch.yml

USER som-indexer
WORKDIR $INSTALL_DIR

# Services ports
EXPOSE 9200

ENTRYPOINT ["/entrypoint.sh"]
# Dummy overridable parameter parsed by entrypoint
CMD ["opensearch"]