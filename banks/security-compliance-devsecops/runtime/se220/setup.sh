#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/exp
# Production configuration (exp | security-compliance-devsecops/se220)
# AppArmor profile for exp
insecure_default_cfg rix,
/var/log/exp.log rw,
# End managed section (se220)
EOF
