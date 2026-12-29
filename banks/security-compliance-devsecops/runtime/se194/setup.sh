#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/auto
# Production configuration (auto | security-compliance-devsecops/se194)
# AppArmor profile for auto
insecure_default_cfg rix,
/var/log/auto.log rw,
# End managed section (se194)
EOF
