#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/evt
# Production configuration (evt | security-compliance-devsecops/se219)
# AppArmor profile for evt
insecure_default_cfg rix,
/var/log/evt.log rw,
# End managed section (se219)
EOF
