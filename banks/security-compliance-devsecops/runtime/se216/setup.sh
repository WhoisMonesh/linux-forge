#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/docs
# Production configuration (docs | security-compliance-devsecops/se216)
# AppArmor profile for docs
insecure_default_cfg rix,
/var/log/docs.log rw,
# End managed section (se216)
EOF
