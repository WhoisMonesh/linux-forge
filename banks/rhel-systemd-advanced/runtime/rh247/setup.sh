#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/mesh.conf
# Production configuration: mesh.conf (tmpfiles-d-cleanup-spec-mesh | rh247)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh247)
EOF
