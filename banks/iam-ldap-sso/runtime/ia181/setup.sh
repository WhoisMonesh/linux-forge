#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/kiosk.conf
# Production configuration: kiosk.conf (sssd-domain-profile-kiosk-ss | ia181)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia181)
EOF
chmod 0644 /etc/sssd/conf.d/kiosk.conf
