# Som containers for Docker

[![Slack](https://img.shields.io/badge/slack-join-blue.svg)](https://som.com/community/join-us-on-slack/)
[![Email](https://img.shields.io/badge/email-join-blue.svg)](https://groups.google.com/forum/#!forum/som)
[![Documentation](https://img.shields.io/badge/docs-view-green.svg)](https://documentation.som.com)
[![Documentation](https://img.shields.io/badge/web-view-green.svg)](https://som.com)

In this repository you will find the containers to run:

* Som manager: it runs the Som manager, Som API and Filebeat OSS
* Som dashboard: provides a web user interface to browse through alert data and allows you to visualize the agents configuration and status.
* Som indexer: Som indexer container (working as a single-node cluster or as a multi-node cluster). **Be aware to increase the `vm.max_map_count` setting, as it's detailed in the [Som documentation](https://documentation.som.com/current/docker/som-container.html#increase-max-map-count-on-your-host-linux).**
* Som agent: This container contains the Som agent services. Current functionality is limited.

The folder `build-docker-images` contains a README explaining how to build the Som images and the necessary assets.
The folder `indexer-certs-creator` contains a README explaining how to create the certificates creator tool and the necessary assets.
The folder `single-node` contains a README explaining how to run a Som environment with one Som manager, one Som indexer, and one Som dashboard.
The folder `multi-node` contains a README explaining how to run a Som environment with two Som managers, three Som indexers, and one Som dashboard.
The folder `som-agent` contains a README explaining how to run a container with Som agent.

## Documentation

* [Som full documentation](http://documentation.som.com)
* [Som documentation for Docker](https://documentation.som.com/current/docker/index.html)
* [Docker Hub](https://hub.docker.com/u/som)

## Directory structure

	├── build-docker-images
	│   ├── build-images.sh
	│   ├── build-images.yml
	│   ├── README.md
	│   ├── som-agent
	│   │   ├── config
	│   │   │   ├── check_repository.sh
	│   │   │   └── etc
	│   │   │       ├── cont-init.d
	│   │   │       │   ├── 0-som-init
	│   │   │       │   └── 1-agent
	│   │   │       └── services.d
	│   │   │           └── ossec-logs
	│   │   │               └── run
	│   │   └── Dockerfile
	│   ├── som-dashboard
	│   │   ├── config
	│   │   │   ├── check_repository.sh
	│   │   │   ├── config.sh
	│   │   │   ├── config.yml
	│   │   │   ├── entrypoint.sh
	│   │   │   ├── som_app_config.sh
	│   │   │   └── som.yml
	│   │   └── Dockerfile
	│   ├── som-indexer
	│   │   ├── config
	│   │   │   ├── action_groups.yml
	│   │   │   ├── check_repository.sh
	│   │   │   ├── config.sh
	│   │   │   ├── config.yml
	│   │   │   ├── entrypoint.sh
	│   │   │   ├── internal_users.yml
	│   │   │   ├── opensearch.yml
	│   │   │   ├── roles_mapping.yml
	│   │   │   ├── roles.yml
	│   │   │   └── securityadmin.sh
	│   │   └── Dockerfile
	│   └── som-manager
	│       ├── config
	│       │   ├── check_repository.sh
	│       │   ├── create_user.py
	│       │   ├── etc
	│       │   │   ├── cont-init.d
	│       │   │   │   ├── 0-som-init
	│       │   │   │   ├── 1-config-filebeat
	│       │   │   │   └── 2-manager
	│       │   │   └── services.d
	│       │   │       ├── filebeat
	│       │   │       │   ├── finish
	│       │   │       │   └── run
	│       │   │       └── ossec-logs
	│       │   │           └── run
	│       │   ├── filebeat_module.sh
	│       │   ├── filebeat.yml
	│       │   ├── permanent_data.env
	│       │   └── permanent_data.sh
	│       └── Dockerfile
	├── CHANGELOG.md
	├── docs
	│   ├── book.toml
	│   ├── build.sh
	│   ├── dev
	│   │   ├── build-image.md
	│   │   ├── README.md
	│   │   ├── run-tests.md
	│   │   └── setup.md
	│   ├── README.md
	│   ├── ref
	│   │   ├── configuration
	│   │   │   ├── configuration-files.md
	│   │   │   ├── environment-variables.md
	│   │   │   └── README.md
	│   │   ├── getting-started
	│   │   │   ├── deployment
	│   │   │   │   ├── multi-node.md
	│   │   │   │   ├── README.md
	│   │   │   │   ├── single-node.md
	│   │   │   │   └── som-agent.md
	│   │   │   ├── README.md
	│   │   │   └── requirements.md
	│   │   ├── glossary.md
	│   │   ├── Introduction
	│   │   │   ├── compatibility.md
	│   │   │   ├── description.md
	│   │   │   └── README.md
	│   │   ├── README.md
	│   │   └── upgrade.md
	│   ├── server.sh
	│   └── SUMMARY.md
	├── indexer-certs-creator
	│   ├── config
	│   │   └── entrypoint.sh
	│   ├── Dockerfile
	│   └── README.md
	├── LICENSE
	├── multi-node
	│   ├── config
	│   │   ├── certs.yml
	│   │   ├── nginx
	│   │   │   └── nginx.conf
	│   │   ├── som_cluster
	│   │   │   ├── som_manager.conf
	│   │   │   └── som_worker.conf
	│   │   ├── som_dashboard
	│   │   │   ├── opensearch_dashboards.yml
	│   │   │   └── som.yml
	│   │   └── som_indexer
	│   │       ├── internal_users.yml
	│   │       ├── som1.indexer.yml
	│   │       ├── som2.indexer.yml
	│   │       └── som3.indexer.yml
	│   ├── docker-compose.yml
	│   ├── generate-indexer-certs.yml
	│   ├── Migration-to-Som-4.4.md
	│   ├── README.md
	│   └── volume-migrator.sh
	├── README.md
	├── SECURITY.md
	├── single-node
	│   ├── config
	│   │   ├── certs.yml
	│   │   ├── som_cluster
	│   │   │   └── som_manager.conf
	│   │   ├── som_dashboard
	│   │   │   ├── opensearch_dashboards.yml
	│   │   │   └── som.yml
	│   │   ├── som_indexer
	│   │   │   ├── internal_users.yml
	│   │   │   └── som.indexer.yml
	│   │   └── som_indexer_ssl_certs  [error opening dir]
	│   ├── docker-compose.yml
	│   ├── generate-indexer-certs.yml
	│   └── README.md
	├── VERSION.json
	└── som-agent
		├── config
		│   └── som-agent-conf
		└── docker-compose.yml

## Branches

* `main` branch contains the latest code, be aware of possible bugs on this branch.

## Compatibility Matrix

| Som version | ODFE    | XPACK  |
|---------------|---------|--------|
| v4.3.0+       |         |        |
| v4.2.7        | 1.13.2  | 7.11.2 |
| v4.2.6        | 1.13.2  | 7.11.2 |
| v4.2.5        | 1.13.2  | 7.11.2 |
| v4.2.4        | 1.13.2  | 7.11.2 |
| v4.2.3        | 1.13.2  | 7.11.2 |
| v4.2.2        | 1.13.2  | 7.11.2 |
| v4.2.1        | 1.13.2  | 7.11.2 |
| v4.2.0        | 1.13.2  | 7.10.2 |
| v4.1.5        | 1.13.2  | 7.10.2 |
| v4.1.4        | 1.12.0  | 7.10.2 |
| v4.1.3        | 1.12.0  | 7.10.2 |
| v4.1.2        | 1.12.0  | 7.10.2 |
| v4.1.1        | 1.12.0  | 7.10.2 |
| v4.1.0        | 1.12.0  | 7.10.2 |
| v4.0.4        | 1.11.0  |        |
| v4.0.3        | 1.11.0  |        |
| v4.0.2        | 1.11.0  |        |
| v4.0.1        | 1.11.0  |        |
| v4.0.0        | 1.10.1  |        |

## Credits and Thank you

These Docker containers are based on:

*  "deviantony" dockerfiles which can be found at [https://github.com/deviantony/docker-elk](https://github.com/deviantony/docker-elk)
*  "xetus-oss" dockerfiles, which can be found at [https://github.com/xetus-oss/docker-ossec-server](https://github.com/xetus-oss/docker-ossec-server)

We thank them and everyone else who has contributed to this project.

## License and copyright

Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)

## Web references

[Som website](http://som.com)