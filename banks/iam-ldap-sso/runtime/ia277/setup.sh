#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-dns
# Production configuration (custom-dns | iam-ldap-sso/ia277)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA277
# End managed section (ia277)
EOF
