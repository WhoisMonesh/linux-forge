#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-hr
# Production configuration (custom-hr | iam-ldap-sso/ia297)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA297
# End managed section (ia297)
EOF
