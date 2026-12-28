#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/git.conf
# Production configuration: git.conf (squid-acl-policy-git-squid | ed167)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED167 dstdomain .git.internal
http_access allow allow_git
# End of managed configuration (ed167)
EOF
