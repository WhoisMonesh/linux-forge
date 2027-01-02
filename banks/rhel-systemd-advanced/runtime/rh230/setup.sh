#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/gql.conf
# Production configuration: gql.conf (tmpfiles-d-cleanup-spec-gql- | rh230)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh230)
EOF
