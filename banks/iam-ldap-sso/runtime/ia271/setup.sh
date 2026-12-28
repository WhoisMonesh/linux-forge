#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cms
# Production configuration (custom-cms | iam-ldap-sso/ia271)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA271
# End managed section (ia271)
EOF
