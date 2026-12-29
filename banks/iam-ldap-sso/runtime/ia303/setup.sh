#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-job
# Production configuration (custom-job | iam-ldap-sso/ia303)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia303)
EOF
