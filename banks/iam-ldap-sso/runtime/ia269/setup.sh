#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-ci
# Production configuration (custom-ci | iam-ldap-sso/ia269)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA269
# End managed section (ia269)
EOF
