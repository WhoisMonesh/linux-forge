#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/batch.conf
# Production configuration: batch.conf (squid-acl-policy-batch-squid | ed134)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .batch.internal
http_access allow allow_batch
# End of managed configuration (ed134)
EOF
