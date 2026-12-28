#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-adm
# Production configuration (custom-adm | iam-ldap-sso/ia250)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA250
# End managed section (ia250)
EOF
