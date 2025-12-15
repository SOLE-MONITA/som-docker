# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
FROM amazonlinux:2023

RUN yum update -y && yum install openssl curl-minimal -y

WORKDIR /

COPY config/entrypoint.sh /

RUN chmod 700 /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]