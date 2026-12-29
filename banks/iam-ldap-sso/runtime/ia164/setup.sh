#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/form.conf
# Production configuration: form.conf (sssd-domain-profile-form-sss | ia164)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia164)
EOF
chmod 0644 /etc/sssd/conf.d/form.conf
