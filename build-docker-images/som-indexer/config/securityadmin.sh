# Som Docker Copyright (C) 2017, Som Inc. (License GPLv2)
sleep 30
bash /usr/share/som-indexer/plugins/opensearch-security/tools/securityadmin.sh -cd /usr/share/som-indexer/opensearch-security/ -nhnv -cacert  $CACERT -cert $CERT -key $KEY -p 9200 -icl