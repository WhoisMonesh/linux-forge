#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cert.conf
# Production configuration: cert.conf (squid-acl-policy-cert-squid | ed143)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED143 dstdomain .cert.internal
http_access allow allow_cert
# End of managed configuration (ed143)
EOF
