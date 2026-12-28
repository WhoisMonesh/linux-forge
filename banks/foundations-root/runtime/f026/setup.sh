#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/log-reader
# Production configuration (log-reader | foundations-root/f026)
LEGACY_SUDO_RULE_f026
# End managed section (f026)
EOF
chmod 0644 /etc/sudoers.d/log-reader
