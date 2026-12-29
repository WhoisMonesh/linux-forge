#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/batch
# Production configuration (batch | security-compliance-devsecops/se196)
# AppArmor profile for batch
insecure_default_cfg rix,
/var/log/batch.log rw,
# End managed section (se196)
EOF
