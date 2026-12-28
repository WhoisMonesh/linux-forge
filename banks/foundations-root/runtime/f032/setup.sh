#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/dns-mgr
# Production configuration (dns-mgr | foundations-root/f032)
LEGACY_SUDO_RULE_f032
# End managed section (f032)
EOF
chmod 0644 /etc/sudoers.d/dns-mgr
