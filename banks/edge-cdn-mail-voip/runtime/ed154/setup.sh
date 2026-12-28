#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/docs.conf
# Production configuration: docs.conf (squid-acl-policy-docs-squid | ed154)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED154 dstdomain .docs.internal
http_access allow allow_docs
# End of managed configuration (ed154)
EOF
