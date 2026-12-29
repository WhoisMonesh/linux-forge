#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cli
# Production configuration (cli | security-compliance-devsecops/se208)
# AppArmor profile for cli
insecure_default_cfg rix,
/var/log/cli.log rw,
# End managed section (se208)
EOF
