#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/grpc.conf
# Production configuration: grpc.conf (squid-acl-policy-grpc-squid | ed169)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED169 dstdomain .grpc.internal
http_access allow allow_grpc
# End of managed configuration (ed169)
EOF
