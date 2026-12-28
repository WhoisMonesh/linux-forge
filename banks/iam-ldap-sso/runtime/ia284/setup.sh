#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-file
# Production configuration (custom-file | iam-ldap-sso/ia284)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA284
# End managed section (ia284)
EOF
