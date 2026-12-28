#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/file.conf
# Production configuration: file.conf (squid-acl-policy-file-squid | ed160)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED160 dstdomain .file.internal
http_access allow allow_file
# End of managed configuration (ed160)
EOF
