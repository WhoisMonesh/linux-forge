#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-calc
# Production configuration (custom-calc | iam-ldap-sso/ia264)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia264)
EOF
