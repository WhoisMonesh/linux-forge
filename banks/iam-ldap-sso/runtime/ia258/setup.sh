#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-batch
# Production configuration (custom-batch | iam-ldap-sso/ia258)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia258)
EOF
