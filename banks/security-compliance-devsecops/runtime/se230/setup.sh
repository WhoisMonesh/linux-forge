#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/gql
# Production configuration (gql | security-compliance-devsecops/se230)
# AppArmor profile for gql
insecure_default_cfg rix,
/var/log/gql.log rw,
# End managed section (se230)
EOF
