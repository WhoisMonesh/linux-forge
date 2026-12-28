#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/mail
# Production configuration (mail | security-compliance-devsecops/se245)
# AppArmor profile for mail
LEGACY_DRIFT_SE245 rix,
/var/log/mail.log rw,
# End managed section (se245)
EOF
