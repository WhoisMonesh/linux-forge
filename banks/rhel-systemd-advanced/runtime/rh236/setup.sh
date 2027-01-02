#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/iam.conf
# Production configuration: iam.conf (tmpfiles-d-cleanup-spec-iam- | rh236)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh236)
EOF
