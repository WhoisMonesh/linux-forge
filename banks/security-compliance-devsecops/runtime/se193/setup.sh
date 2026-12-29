#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/auth
# Production configuration (auth | security-compliance-devsecops/se193)
# AppArmor profile for auth
insecure_default_cfg rix,
/var/log/auth.log rw,
# End managed section (se193)
EOF
