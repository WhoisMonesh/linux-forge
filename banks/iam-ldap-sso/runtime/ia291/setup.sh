#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-git
# Production configuration (custom-git | iam-ldap-sso/ia291)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA291
# End managed section (ia291)
EOF
