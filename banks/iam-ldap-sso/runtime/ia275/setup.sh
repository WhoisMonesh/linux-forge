#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-data
# Production configuration (custom-data | iam-ldap-sso/ia275)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA275
# End managed section (ia275)
EOF
