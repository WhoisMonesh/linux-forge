#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-kiosk
# Production configuration (custom-kiosk | iam-ldap-sso/ia305)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia305)
EOF
