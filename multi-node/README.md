# Deploy Som Docker in multi node configuration

This deployment is defined in the `docker-compose.yml` file with two Som manager containers, three Som indexer containers, and one Som dashboard container. It can be deployed by following these steps:

1) Increase max_map_count on your host (Linux). This command must be run with root permissions:
```
$ sysctl -w vm.max_map_count=262144
```

2) Download the certificate creation script and config.yml file:
```
$ curl -sO https://packages.som.com/5.0/som-certs-tool.sh
$ curl -sO https://packages.som.com/5.0/config.yml
```

3) Edit the config.yml file with the configuration of the Som components to be deployed
```
nodes:
  # Som indexer server nodes
  indexer:
    - name: som1.indexer
      ip: som1.indexer
    - name: som2.indexer
      ip: som2.indexer
    - name: som3.indexer
      ip: som3.indexer

  # Som server nodes
  # Use node_type only with more than one Som manager
  server:
    - name: som.master
      ip: som.master
      node_type: master
    - name: som.worker
      ip: som.worker
      node_type: worker

  # Som dashboard node
  dashboard:
    - name: som.dashboard
      ip: som.dashboard
```

4) Run the certificate creation script:
```
bash ./som-certs-tool.sh -A
```

5) Start the environment with docker compose:

- In the foregroud:
```
$ docker compose up
```

- In the background:
```
$ docker compose up -d
```


The environment takes about 1 minute to get up (depending on your Docker host) for the first time since Som Indexer must be started for the first time and the indexes and index patterns must be generated.
