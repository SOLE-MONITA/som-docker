# Development Guide - Setup Environment

This section outlines the steps required to set up your local development environment for working with the Som-Docker project (version 5.0.0). A proper setup is crucial for building images, running tests, and contributing effectively.

## Prerequisites

Before you begin, ensure your system meets the following requirements:

1.  **Operating System**:
    * A Linux-based distribution is recommended (e.g., Ubuntu, RedHat).
    * macOS or Windows with WSL 2 can also be used, but some scripts might require adjustments.

2.  **Docker and Docker Compose**:
    * **Docker Engine**: Install the latest stable version of Docker Engine. Refer to the [official Docker documentation](https://docs.docker.com/engine/install/) for installation instructions specific to your OS.

3.  **Git**:
    * Install Git for cloning the repository and managing versions. Most systems have Git pre-installed. If not, visit [https://git-scm.com/downloads](https://git-scm.com/downloads).

5.  **Sufficient System Resources**:
    * **RAM**: At least 8GB of RAM is recommended, especially if you plan to run multiple Som components locally. 16GB or more is ideal.
    * **CPU**: A multi-core processor (2+ cores) is recommended.
    * **Disk Space**: Ensure you have sufficient disk space (at least 20-30GB) for Docker images, containers, and Som data.

## Setting Up the Environment

Follow these steps to prepare your development environment:

1.  **Clone the Repository**:
    Clone the `som-docker` repository from GitHub. It's important to check out the specific branch you intend to work with, in this case, `5.0.0`.

    ```bash
    git clone [https://github.com/som/som-docker.git](https://github.com/som/som-docker.git)
    cd som-docker
    git checkout v5.0.0
    ```

2.  **Verify Docker Installation**:
    Ensure Docker is running and accessible by your user (you might need to add your user to the `docker` group or use `sudo`).

    ```bash
    docker --version
    docker info
    ```
    These commands should output the versions of Docker and information about your Docker setup without errors.

3.  **Review Project Structure**:
    Familiarize yourself with the directory structure of the cloned repository. Key directories often include:
    * `build-docker-images/som-manager/`: Dockerfile and related files for the Som manager.
    * `build-docker-images/som-indexer/`: Dockerfile and related files for the Som indexer.
    * `build-docker-images/som-dashboard/`: Dockerfile and related files for the Som dashboard.
    * `build-docker-images/som-agent/` : Dockerfile and related files for Som agents.
    * `single-node/` : Compose and configuration files for Som deployment with 1 container of each Som component.
    * `multi-node/` : Compose and configuration files for Som deployment with 1 container of Som dashboardm 2 containers of Som manager (1 master and 1 worker) and 3 containers of Som indexer.
    * `som-agent/` : Compose and configuration files for Som agent deployment.

