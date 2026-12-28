#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/batch.conf
# Production configuration: batch.conf (squid-acl-policy-batch-squid | ed134)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED134 dstdomain .batch.internal
http_access allow allow_batch
# End of managed configuration (ed134)
EOF
