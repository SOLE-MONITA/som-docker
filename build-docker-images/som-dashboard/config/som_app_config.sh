#!/bin/bash
# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)

som_url="${SOM_API_URL:-https://som}"
som_port="${API_PORT:-55000}"
api_username="${API_USERNAME:-som-wui}"
api_password="${API_PASSWORD:-som-wui}"
api_run_as="${RUN_AS:-false}"

dashboard_config_file="/usr/share/som-dashboard/data/som/config/som.yml"

declare -A CONFIG_MAP=(
  [pattern]=$PATTERN
  [checks.pattern]=$CHECKS_PATTERN
  [checks.template]=$CHECKS_TEMPLATE
  [checks.api]=$CHECKS_API
  [checks.setup]=$CHECKS_SETUP
  [timeout]=$APP_TIMEOUT
  [api.selector]=$API_SELECTOR
  [ip.selector]=$IP_SELECTOR
  [ip.ignore]=$IP_IGNORE
  [som.monitoring.enabled]=$SOM_MONITORING_ENABLED
  [som.monitoring.frequency]=$SOM_MONITORING_FREQUENCY
  [som.monitoring.shards]=$SOM_MONITORING_SHARDS
  [som.monitoring.replicas]=$SOM_MONITORING_REPLICAS
)

for i in "${!CONFIG_MAP[@]}"
do
    if [ "${CONFIG_MAP[$i]}" != "" ]; then
        sed -i 's/.*#'"$i"'.*/'"$i"': '"${CONFIG_MAP[$i]}"'/' $dashboard_config_file
    fi
done

grep -q 1513629884013 $dashboard_config_file
_config_exists=$?

if [[ $_config_exists -ne 0 ]]; then
  cat << EOF >> $dashboard_config_file
  hosts:
    - 1513629884013:
        url: $som_url
        port: $som_port
        username: $api_username
        password: $api_password
        run_as: $api_run_as
  EOF
else
  echo "Som APP already configured"
fi
