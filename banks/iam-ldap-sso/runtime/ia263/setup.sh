#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cache
# Production configuration (custom-cache | iam-ldap-sso/ia263)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia263)
EOF
