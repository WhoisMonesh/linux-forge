#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-iam
# Production configuration (custom-iam | iam-ldap-sso/ia298)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA298
# End managed section (ia298)
EOF
