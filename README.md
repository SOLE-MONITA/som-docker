# Som containers for Docker

[![Slack](https://img.shields.io/badge/slack-join-blue.svg)](https://som.com/community/join-us-on-slack/)
[![Email](https://img.shields.io/badge/email-join-blue.svg)](https://groups.google.com/forum/#!forum/som)

## Description

The `som/som-docker` repository provides resources to deploy the Som cybersecurity platform using Docker containers. This setup enables easy installation and orchestration of the full Som stack, including the Som server, dashboard (based on OpenSearch Dashboards), and OpenSearch for indexing and search.

## Capabilities

- Full deployment of the Som stack using Docker.
- `docker compose` support for orchestration.
- Scalable architecture with multi-node support.
- Data persistence through configurable volumes.
- Ready-to-use configurations for production or testing environments.

## Branch Convention

- `main`: Developing and testing of new features.
- `X.Y.Z`: Version-specific branches (e.g., `5.0.0`, `4.14.0`, etc.).

## Documentation

Official documentation is available at:

[https://documentation.som.com/current/deployment-options/docker/index.html](https://documentation.som.com/current/deployment-options/docker/index.html)

You can also explore internal documentation in the [`docs`](https://github.com/som/som-docker/tree/main/docs) folder of this repository.

## Get Involved

- **Fork the repository** and create your own branches to add features or fix bugs.
- **Open issues** to report bugs or request features.
- **Submit pull requests** following the contributing guidelines.
- Participate in [discussions](https://github.com/som/som-docker/discussions) if available.

## Authors / Maintainers

These Docker containers are based on:

*  "deviantony" dockerfiles which can be found at [https://github.com/deviantony/docker-elk](https://github.com/deviantony/docker-elk)
*  "xetus-oss" dockerfiles, which can be found at [https://github.com/xetus-oss/docker-ossec-server](https://github.com/xetus-oss/docker-ossec-server)

This project is maintained by the [Som](https://som.com) team, with active contributions from the community.

See the full list of contributors at:
[https://github.com/som/som-docker/graphs/contributors](https://github.com/som/som-docker/graphs/contributors)

We thank them and everyone else who has contributed to this project.

## License and copyright

Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)

## Web references

[Som website](http://som.com)
