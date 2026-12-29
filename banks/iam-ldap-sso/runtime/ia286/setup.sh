#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-flag
# Production configuration (custom-flag | iam-ldap-sso/ia286)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia286)
EOF
