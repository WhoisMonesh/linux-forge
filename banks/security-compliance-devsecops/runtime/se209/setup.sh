#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cms
# Production configuration (cms | security-compliance-devsecops/se209)
# AppArmor profile for cms
insecure_default_cfg rix,
/var/log/cms.log rw,
# End managed section (se209)
EOF
