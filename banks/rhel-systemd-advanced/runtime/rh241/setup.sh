#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/job.conf
# Production configuration: job.conf (tmpfiles-d-cleanup-spec-job- | rh241)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh241)
EOF
