# LDAP OU/User LDIF: meta (ldap)

Configuration drift was detected during routine verification for **`LDAP OU/User LDIF: meta (ldap)`**. A full configuration file is already staged at **`/etc/ldap/ldif/meta.ldif`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ldap/ldif/meta.ldif` and remediate the misconfigured/drifted setting so that it enforces **`uid=meta,ou=users`**.
- Preserve the rest of the existing file structure and verify the change before grading.
