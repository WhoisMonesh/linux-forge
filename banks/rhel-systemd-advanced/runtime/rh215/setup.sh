#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/dns.conf
# Production configuration: dns.conf (tmpfiles-d-cleanup-spec-dns- | rh215)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh215)
EOF
