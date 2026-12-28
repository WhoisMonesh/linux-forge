# LDAP OU/User LDIF: key (ldap)

Configuration drift was detected during routine verification for **`LDAP OU/User LDIF: key (ldap)`**. A full configuration file is already staged at **`/etc/ldap/ldif/key.ldif`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ldap/ldif/key.ldif` and remediate the misconfigured/drifted setting so that it enforces **`uid=key,ou=users`**.
- Preserve the rest of the existing file structure and verify the change before grading.
