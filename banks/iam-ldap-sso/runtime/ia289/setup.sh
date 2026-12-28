#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-fw
# Production configuration (custom-fw | iam-ldap-sso/ia289)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA289
# End managed section (ia289)
EOF
