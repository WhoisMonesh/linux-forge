#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/calc.conf
# Production configuration: calc.conf (kerberos-realm-config-calc-k | ia078)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.calc.internal
  }
# End of managed configuration (ia078)
EOF
