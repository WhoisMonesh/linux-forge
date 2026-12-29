#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/mail.conf
# Production configuration: mail.conf (sssd-domain-profile-mail-sss | ia183)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia183)
EOF
chmod 0644 /etc/sssd/conf.d/mail.conf
