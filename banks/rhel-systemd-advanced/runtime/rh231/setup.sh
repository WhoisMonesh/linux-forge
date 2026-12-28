#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/grpc.conf
# Production configuration: grpc.conf (tmpfiles-d-cleanup-spec-grpc | rh231)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH231 0750 root root 1d
# End of managed configuration (rh231)
EOF
