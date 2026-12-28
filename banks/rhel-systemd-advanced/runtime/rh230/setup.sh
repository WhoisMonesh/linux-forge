#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/gql.conf
# Production configuration: gql.conf (tmpfiles-d-cleanup-spec-gql- | rh230)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH230 0750 root root 1d
# End of managed configuration (rh230)
EOF
