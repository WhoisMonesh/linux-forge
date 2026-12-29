#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-map
# Production configuration (custom-map | iam-ldap-sso/ia308)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia308)
EOF
