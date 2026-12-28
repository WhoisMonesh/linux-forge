#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-idx
# Production configuration (custom-idx | iam-ldap-sso/ia299)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA299
# End managed section (ia299)
EOF
