#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/calc
# Production configuration (calc | security-compliance-devsecops/se202)
# AppArmor profile for calc
insecure_default_cfg rix,
/var/log/calc.log rw,
# End managed section (se202)
EOF
