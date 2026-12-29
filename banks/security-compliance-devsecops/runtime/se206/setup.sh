#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/chat
# Production configuration (chat | security-compliance-devsecops/se206)
# AppArmor profile for chat
insecure_default_cfg rix,
/var/log/chat.log rw,
# End managed section (se206)
EOF
