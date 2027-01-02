#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cli.conf
# Production configuration: cli.conf (tmpfiles-d-cleanup-spec-cli- | rh208)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh208)
EOF
