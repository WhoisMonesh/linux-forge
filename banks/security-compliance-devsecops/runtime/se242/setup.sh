#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/key
# Production configuration (key | security-compliance-devsecops/se242)
# AppArmor profile for key
insecure_default_cfg rix,
/var/log/key.log rw,
# End managed section (se242)
EOF
