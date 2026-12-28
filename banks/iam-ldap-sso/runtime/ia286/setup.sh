#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-flag
# Production configuration (custom-flag | iam-ldap-sso/ia286)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA286
# End managed section (ia286)
EOF
