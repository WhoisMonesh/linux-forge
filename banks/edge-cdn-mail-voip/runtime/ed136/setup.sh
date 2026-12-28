#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/blob.conf
# Production configuration: blob.conf (squid-acl-policy-blob-squid | ed136)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED136 dstdomain .blob.internal
http_access allow allow_blob
# End of managed configuration (ed136)
EOF
