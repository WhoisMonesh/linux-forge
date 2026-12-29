#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/iam
# Production configuration (iam | security-compliance-devsecops/se236)
# AppArmor profile for iam
insecure_default_cfg rix,
/var/log/iam.log rw,
# End managed section (se236)
EOF
