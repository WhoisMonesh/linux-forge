#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/pkg-updater
# Production configuration (pkg-updater | foundations-root/f029)
LEGACY_SUDO_RULE_f029
# End managed section (f029)
EOF
chmod 0644 /etc/sudoers.d/pkg-updater
