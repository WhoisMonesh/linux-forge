#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/mesh.conf
# Production configuration: mesh.conf (squid-acl-policy-mesh-squid | ed185)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED185 dstdomain .mesh.internal
http_access allow allow_mesh
# End of managed configuration (ed185)
EOF
