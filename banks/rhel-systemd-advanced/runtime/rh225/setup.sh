#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/flow.conf
# Production configuration: flow.conf (tmpfiles-d-cleanup-spec-flow | rh225)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh225)
EOF
