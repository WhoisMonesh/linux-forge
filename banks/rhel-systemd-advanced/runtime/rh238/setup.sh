#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/img.conf
# Production configuration: img.conf (tmpfiles-d-cleanup-spec-img- | rh238)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh238)
EOF
