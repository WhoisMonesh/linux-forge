#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/git
# Production configuration (git | security-compliance-devsecops/se229)
# AppArmor profile for git
LEGACY_DRIFT_SE229 rix,
/var/log/git.log rw,
# End managed section (se229)
EOF
