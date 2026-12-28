#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/form.conf
# Production configuration: form.conf (kerberos-realm-config-form-k | ia102)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA102 = {
    kdc = kdc.form.internal
  }
# End of managed configuration (ia102)
EOF
