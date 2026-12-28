#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/file
# Production configuration (file | security-compliance-devsecops/se222)
# AppArmor profile for file
LEGACY_DRIFT_SE222 rix,
/var/log/file.log rw,
# End managed section (se222)
EOF
