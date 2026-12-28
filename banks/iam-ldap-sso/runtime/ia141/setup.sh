#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cart.conf
# Production configuration: cart.conf (sssd-domain-profile-cart-sss | ia141)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia141
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia141)
EOF
chmod 0644 /etc/sssd/conf.d/cart.conf
