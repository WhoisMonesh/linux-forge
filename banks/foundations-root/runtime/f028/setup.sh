#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/fw-operator
# Production configuration (fw-operator | foundations-root/f028)
LEGACY_SUDO_RULE_f028
# End managed section (f028)
EOF
chmod 0644 /etc/sudoers.d/fw-operator
