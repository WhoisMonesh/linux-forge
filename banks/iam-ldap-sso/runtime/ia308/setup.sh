#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-map
# Production configuration (custom-map | iam-ldap-sso/ia308)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA308
# End managed section (ia308)
EOF
