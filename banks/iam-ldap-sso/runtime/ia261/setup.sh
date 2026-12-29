#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-boot
# Production configuration (custom-boot | iam-ldap-sso/ia261)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia261)
EOF
