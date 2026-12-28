#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-api
# Production configuration (custom-api | iam-ldap-sso/ia252)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA252
# End managed section (ia252)
EOF
