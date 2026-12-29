#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cart.conf
# Production configuration: cart.conf (kerberos-realm-config-cart-k | ia079)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.cart.internal
  }
# End of managed configuration (ia079)
EOF
