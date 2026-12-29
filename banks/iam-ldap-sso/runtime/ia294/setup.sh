#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-gw
# Production configuration (custom-gw | iam-ldap-sso/ia294)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia294)
EOF
