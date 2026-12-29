#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/git
# Production configuration (git | security-compliance-devsecops/se229)
# AppArmor profile for git
insecure_default_cfg rix,
/var/log/git.log rw,
# End managed section (se229)
EOF
