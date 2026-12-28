#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/tls-renew
# Production configuration (tls-renew | foundations-root/f033)
LEGACY_SUDO_RULE_f033
# End managed section (f033)
EOF
chmod 0644 /etc/sudoers.d/tls-renew
