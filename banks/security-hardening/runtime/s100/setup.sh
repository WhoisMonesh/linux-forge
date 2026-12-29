#!/usr/bin/env bash
mkdir -p /etc
cat <<'EOF' > /etc/issue.net
# Production configuration (issue.net | security-hardening/s100)
insecure_default_opt
# End managed section (s100)
EOF
