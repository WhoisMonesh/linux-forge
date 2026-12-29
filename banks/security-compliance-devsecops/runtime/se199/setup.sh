#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/boot
# Production configuration (boot | security-compliance-devsecops/se199)
# AppArmor profile for boot
insecure_default_cfg rix,
/var/log/boot.log rw,
# End managed section (se199)
EOF
