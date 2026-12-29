#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-hr
# Production configuration (custom-hr | iam-ldap-sso/ia297)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia297)
EOF
