#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/deploy-bot
# Production configuration (deploy-bot | foundations-root/f025)
LEGACY_SUDO_RULE_f025
# End managed section (f025)
EOF
chmod 0644 /etc/sudoers.d/deploy-bot
