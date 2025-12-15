# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
FROM amazonlinux:2023

RUN rm /bin/sh && ln -s /bin/bash /bin/sh

ARG SOM_VERSION
ARG SOM_TAG_REVISION
ARG S6_VERSION="v2.2.0.3"
ARG SOM_MANAGER='CHANGE_MANAGER_IP'
ARG SOM_MANAGER_PORT='CHANGE_MANAGER_PORT'
ARG SOM_REGISTRATION_SERVER='CHANGE_ENROLL_IP'
ARG SOM_REGISTRATION_PORT='CHANGE_ENROLL_PORT'
ARG SOM_AGENT_NAME='CHANGE_AGENT_NAME'
ARG TARGETARCH
ARG som_agent_url_amd64_rpm
ARG som_agent_url_arm64_rpm

RUN URL_VAR="som_agent_url_${TARGETARCH}_rpm" && \
    agent_url="${!URL_VAR}" && \
    dnf install curl-minimal tar gzip procps -y &&\
    curl -o /som-agent.rpm "${agent_url}" && \
    dnf install /som-agent.rpm -y && \
    rm -rf /som-agent.rpm && \
    dnf clean all && \
    sed -i '/<authorization_pass_path>/d' /var/ossec/etc/ossec.conf && \
    curl --fail --silent -L https://github.com/just-containers/s6-overlay/releases/download/${S6_VERSION}/s6-overlay-amd64.tar.gz \
    -o /tmp/s6-overlay-amd64.tar.gz && \
    tar xzf /tmp/s6-overlay-amd64.tar.gz -C / --exclude="./bin" && \
    tar xzf /tmp/s6-overlay-amd64.tar.gz -C /usr ./bin && \
    rm  /tmp/s6-overlay-amd64.tar.gz

COPY config/etc/ /etc/

ENTRYPOINT [ "/init" ]
