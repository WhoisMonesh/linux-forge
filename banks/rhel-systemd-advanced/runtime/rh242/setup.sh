#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/key.conf
# Production configuration: key.conf (tmpfiles-d-cleanup-spec-key- | rh242)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh242)
EOF
