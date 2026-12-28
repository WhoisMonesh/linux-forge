#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-img
# Production configuration (custom-img | iam-ldap-sso/ia300)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA300
# End managed section (ia300)
EOF
