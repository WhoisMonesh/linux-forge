#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-chat
# Production configuration (custom-chat | iam-ldap-sso/ia268)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia268)
EOF
