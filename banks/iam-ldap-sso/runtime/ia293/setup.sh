#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-grpc
# Production configuration (custom-grpc | iam-ldap-sso/ia293)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA293
# End managed section (ia293)
EOF
