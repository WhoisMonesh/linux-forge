#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ing
# Production configuration (ing | security-compliance-devsecops/se239)
# AppArmor profile for ing
insecure_default_cfg rix,
/var/log/ing.log rw,
# End managed section (se239)
EOF
