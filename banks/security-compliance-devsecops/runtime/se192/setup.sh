#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/arch
# Production configuration (arch | security-compliance-devsecops/se192)
# AppArmor profile for arch
insecure_default_cfg rix,
/var/log/arch.log rw,
# End managed section (se192)
EOF
