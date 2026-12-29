#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cert
# Production configuration (cert | security-compliance-devsecops/se205)
# AppArmor profile for cert
insecure_default_cfg rix,
/var/log/cert.log rw,
# End managed section (se205)
EOF
