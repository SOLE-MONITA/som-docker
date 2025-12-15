# Reference Manual - Getting Started

This section guides you through the initial steps to get your Som-docker (version 5.0.0) environment up and running. We will cover the prerequisites and point you to the deployment instructions.

## Overview

Getting started with Som-Docker involves the following general steps:

1.  **Understanding Requirements**: Ensuring your system meets the necessary hardware and software prerequisites.
2.  **Choosing a Deployment Type**: Deciding whether a single-node or multi-node deployment is suitable for your needs.
3.  **Setting up Docker**: Installing Docker and Docker Compose if you haven't already.
4.  **Obtaining Som-Docker Files**: Cloning the `som-docker` repository or downloading the necessary `docker-compose.yml` and configuration files.
5.  **Deploying the Stack**: Running `docker compose up` to launch the Som components.
6.  **Initial Configuration & Verification**: Performing any initial setup steps and verifying that all components are working correctly.
7.  **Deploying Som Agents**: Installing and configuring Som agents on the endpoints you want to monitor and connecting them to your Som manager.

## Before You Begin

Before diving into the deployment, please ensure you have reviewed:

-   The [Description](ref/Introduction/description.md) of Som-docker to understand the components and architecture.
-   The [Requirements](ref/getting-started/requirements.md) to confirm your environment is suitable.

## Steps to Get Started

1.  **Meet the [Requirements](requirements.md)**:
    Verify that your host system has sufficient RAM, CPU, and disk space. Ensure Docker and Docker Compose are installed and functioning correctly.

2.  **Obtain Som-docker Configuration**:
    You'll need the Docker Compose files and any associated configuration files from the `som-docker` repository for version 5.0.0.
    ```bash
    git clone [https://github.com/som/som-docker.git](https://github.com/som/som-docker.git)
    cd som-docker
    git checkout v5.0.0
    # Navigate to the specific docker-compose directory, e.g., single-node or multi-node
    # cd docker-compose/single-node/ (example path)
    ```
    Alternatively, you might download specific `docker-compose.yml` files if provided as part of a release package.

3.  **Choose Your [Deployment Strategy](deployment/deployment.md)**:
    Som-docker supports different deployment models. Select the one that best fits your use case:
    * **[Single Node Som Stack](deployment/single-node.md)**: Ideal for testing, small environments, or proof-of-concept deployments. All main components (Som manager, Som indexer, Som dashboard) run on a single Docker host.
    * **[Multi Node Som Stack](deployment/multi-node.md)**: Suitable for production environments requiring high availability and scalability. Components might be distributed across multiple hosts or configured in a clustered mode. (Note: True multi-host orchestration often involves Kubernetes, but multi-node within Docker Compose typically refers to clustered Som Indexer/Manager setups on one or more Docker hosts managed carefully).
    * **[Som Agent Deployment](deployment/som-agent.md)**: Instructions for deploying Som agents on your endpoints and connecting them to the Som manager running in Docker.

4.  **Follow Deployment Instructions**:
    Once you've chosen a deployment strategy, follow the detailed instructions provided in the respective sections linked above. This will typically involve:
    * Configuring environment variables (if necessary).
    * Initializing persistent volumes.
    * Starting the services.

5.  **Post-Deployment**:
    After the stack is running:
    * Access the Som Dashboard via your web browser.
    * Verify that all services are healthy.
    * Begin enrolling Som agents.

This Getting Started guide provides a high-level overview. For detailed, step-by-step instructions, please refer to the specific pages linked within this section.
