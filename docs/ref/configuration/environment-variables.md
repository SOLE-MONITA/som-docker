# Environment Variables in Som Docker Deployment

This document outlines the environment variables applicable to the Som Docker deployment, covering the Som Manager, Indexer, Dashboard, and Agent components. It also explains how to override configuration settings using environment variables.

## Table of Contents

- [Som Manager](#som-manager)
- [Som Indexer](#som-indexer)
- [Som Dashboard](#som-dashboard)
- [Som Agent](#som-agent)
- [Overriding Configuration Files with Environment Variables](#overriding-configuration-files-with-environment-variables)

---

## Som Manager

The Som Manager container accepts the following environment variables, which can be set in the `docker-compose.yml` file under the `environment` section:

```yaml
environment:
  - INDEXER_USERNAME=admin
  - INDEXER_PASSWORD=SecretPassword
  - SOM_API_URL=https://som.manager
  - DASHBOARD_USERNAME=kibanaserver
  - DASHBOARD_PASSWORD=kibanaserver
  - API_USERNAME=som-wui
  - API_PASSWORD=MyS3cr37P450r.*-
```

**Variable Descriptions:**

- `INDEXER_USERNAME` / `INDEXER_PASSWORD`: Credentials for accessing the Som Indexer with `admin` user or a user with the same permissions.
- `SOM_API_URL`: URL of the Som API, used by other services for communication.
- `DASHBOARD_USERNAME` / `DASHBOARD_PASSWORD`: Credentials for the Som Dashboard to authenticate with the Indexer.
- `API_USERNAME` / `API_PASSWORD`: Credentials for the Som API user, utilized by the Dashboard for API interactions.

---

## Som Indexer

The Som Indexer services (`single-node` and `multi-node`) use the following environment variable:

```yaml
environment:
  - "OPENSEARCH_JAVA_OPTS=-Xms1g -Xmx1g"
```

**Variable Descriptions:**

- `OPENSEARCH_JAVA_OPTS`: Sets JVM heap size and other Java options.

---

## Som Dashboard

The Som Dashboard container accepts the following environment variables, which should be set in the `docker-compose.yml` file:

```yaml
environment:
  - INDEXER_USERNAME=admin
  - INDEXER_PASSWORD=SecretPassword
  - SOM_API_URL=https://som.manager
  - DASHBOARD_USERNAME=kibanaserver
  - DASHBOARD_PASSWORD=kibanaserver
  - API_USERNAME=som-wui
  - API_PASSWORD=MyS3cr37P450r.*-
```

**Variable Descriptions:**

- `INDEXER_USERNAME` / `INDEXER_PASSWORD`: Credentials used by the Dashboard to authenticate with the Som Indexer.
- `SOM_API_URL`: Base URL of the Som API, used for querying and visualizing security data.
- `DASHBOARD_USERNAME` / `DASHBOARD_PASSWORD`: User credentials for the Dashboard interface.
- `API_USERNAME` / `API_PASSWORD`: API user credentials for authenticating Som API requests initiated by the Dashboard.

These variables are critical for enabling communication between the Som Dashboard, the Som Indexer, and the Som API.

---

## Som Agent

The Som Agent container uses the following environment variables to dynamically update the `ossec.conf` configuration file at runtime:

```yaml
environment:
  - SOM_MANAGER_SERVER=som.manager
  - SOM_MANAGER_PORT=1514
  - SOM_REGISTRATION_SERVER=som.manager
  - SOM_REGISTRATION_PORT=1515
  - SOM_AGENT_NAME=my-agent
  - SOM_REGISTRATION_PASSWORD=StrongPassword
```

These variables are used by the `set_manager_conn()` function in the entrypoint script to replace placeholder values in `ossec.conf` and set the enrollment password.

---

## Overriding Configuration Files with Environment Variables

To override configuration values from files such as `opensearch.yml` and `opensearch_dashboards.yml` using environment variables:

1. Convert the configuration key to uppercase.
2. Replace any dots (`.`) in the key with underscores (`_`).
3. Assign the corresponding value.

### Examples:

| YAML Key                                | Environment Variable                       |
|-----------------------------------------|--------------------------------------------|
| `discovery.type: single-node`           | `DISCOVERY_TYPE=single-node`               |
| `opensearch.hosts: https://url:9200`    | `OPENSEARCH_HOSTS=https://url:9200`        |
| `server.port: 5601`                     | `SERVER_PORT=5601`                         |

This approach allows you to configure the services dynamically via Docker without modifying internal files.

---
