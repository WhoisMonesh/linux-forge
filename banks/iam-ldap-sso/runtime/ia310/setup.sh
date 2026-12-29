#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-meta
# Production configuration (custom-meta | iam-ldap-sso/ia310)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia310)
EOF
