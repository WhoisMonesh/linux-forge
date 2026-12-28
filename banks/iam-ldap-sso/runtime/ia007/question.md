# LDAP OU/User LDIF: auth (ldap)

Configuration drift was detected during routine verification for **`LDAP OU/User LDIF: auth (ldap)`**. A full configuration file is already staged at **`/etc/ldap/ldif/auth.ldif`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ldap/ldif/auth.ldif` and remediate the misconfigured/drifted setting so that it enforces **`uid=auth,ou=users`**.
- Preserve the rest of the existing file structure and verify the change before grading.
