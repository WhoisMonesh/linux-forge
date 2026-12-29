#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-gql
# Production configuration (custom-gql | iam-ldap-sso/ia292)
auth required pam_faillock.so deny=5 unlock_time=900
# cn=old_entry
# End managed section (ia292)
EOF
