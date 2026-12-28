#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/container-op
# Production configuration (container-op | foundations-root/f031)
LEGACY_SUDO_RULE_f031
# End managed section (f031)
EOF
chmod 0644 /etc/sudoers.d/container-op
