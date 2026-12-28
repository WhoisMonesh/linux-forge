#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-blob
# Production configuration (custom-blob | iam-ldap-sso/ia260)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA260
# End managed section (ia260)
EOF
