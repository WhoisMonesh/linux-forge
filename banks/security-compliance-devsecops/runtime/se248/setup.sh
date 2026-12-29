#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/meta
# Production configuration (meta | security-compliance-devsecops/se248)
# AppArmor profile for meta
insecure_default_cfg rix,
/var/log/meta.log rw,
# End managed section (se248)
EOF
