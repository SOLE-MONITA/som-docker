# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
# This has to be exported to make some magic below work.
export DH_OPTIONS

export NAME=som-dashboard
export TARGET_DIR=${CURDIR}/debian/${NAME}
export INSTALLATION_DIR=/usr/share/${NAME}
export CONFIG_DIR=${INSTALLATION_DIR}/config

##############################################################################
# Downloading Cert Gen Tool
##############################################################################
# Variables for certificate generation
CERT_TOOL="som-certs-tool.sh"
CERT_CONFIG_FILE="config.yml"
download_package() {
    local url=$1
    local package=$2
    if curl -fsL "$url" -o "$package"; then
        echo "Downloaded $package"
        return 0
    else
        echo "Error downloading $package from $url"
        return 1
    fi
}
# Download the tool to create the certificates
echo "Downloading the tool to create the certificates..."
download_package "$som_certs_tool" $CERT_TOOL
# Download the config file for the certificate tool
echo "Downloading the config file for the certificate tool..."
download_package "$som_config_yml" $CERT_CONFIG_FILE

# Modify the config file to set the IP to localhost
sed -i 's/  ip:.*/  ip: "127.0.0.1"/' $CERT_CONFIG_FILE

chmod 700 "$CERT_CONFIG_FILE"
# Create the certificates
chmod 755 "$CERT_TOOL" && bash "$CERT_TOOL" -A

# Create certs directory
mkdir -p ${CONFIG_DIR}/certs

# Copy Som dashboard certs to install config dir
mv /etc/som-dashboard/* ${CONFIG_DIR}/
cp -pr /som-certificates/dashboard.pem ${CONFIG_DIR}/certs/dashboard.pem
cp -pr /som-certificates/dashboard-key.pem ${CONFIG_DIR}/certs/dashboard-key.pem
cp -pr /som-certificates/root-ca.key ${CONFIG_DIR}/certs/root-ca.key
cp -pr /som-certificates/root-ca.pem ${CONFIG_DIR}/certs/root-ca.pem
cp -pr /som-certificates/admin.pem ${CONFIG_DIR}/certs/admin.pem
cp -pr /som-certificates/admin-key.pem ${CONFIG_DIR}/certs/admin-key.pem

# Modify opensearch.yml config paths
sed -i "s|/etc/som-dashboard|${CONFIG_DIR}|g" ${CONFIG_DIR}/opensearch_dashboards.yml

chmod -R 500 ${CONFIG_DIR}/certs
chmod -R 400 ${CONFIG_DIR}/certs/*