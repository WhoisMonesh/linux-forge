#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/form.conf
# Production configuration: form.conf (kerberos-realm-config-form-k | ia102)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.form.internal
  }
# End of managed configuration (ia102)
EOF
