#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/git.conf
# Production configuration: git.conf (tmpfiles-d-cleanup-spec-git- | rh229)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh229)
EOF
