# Som Docker Deployment

## Deploying the Som Agent

Follow these steps to deploy the Som agent using Docker.

1.  Navigate to the `som-agent` directory within your repository:
    ```bash
    cd som-agent
    ```

2.  Edit the `docker-compose.yml` file. You need to update the `SOM_MANAGER_SERVER` environment variable with the IP address or hostname of your Som manager.

    Locate the `environment` section for the agent service and update it as follows:
    ```yaml
    # Inside your docker-compose.yml file
    # services:
    #   som-agent:
    #     ...
    environment:
      - SOM_MANAGER_SERVER=<YOUR_SOM_MANAGER_IP_OR_HOSTNAME>
    #     ...
    ```
    **Note:** Replace `<YOUR_SOM_MANAGER_IP_OR_HOSTNAME>` with the actual IP address or hostname of your Som manager.

3.  Start the environment using `docker compose`:

    * To run in the foreground (logs will be displayed in your current terminal, and you can stop it with `Ctrl+C`):
        ```bash
        docker compose up
        ```

    * To run in the background (detached mode, allowing the container to run independently of your terminal):
        ```bash
        docker compose up -d
        ```