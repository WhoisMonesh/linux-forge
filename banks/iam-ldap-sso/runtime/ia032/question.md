# LDAP OU/User LDIF: etl (ldap)

Configuration drift was detected during routine verification for **`LDAP OU/User LDIF: etl (ldap)`**. A full configuration file is already staged at **`/etc/ldap/ldif/etl.ldif`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ldap/ldif/etl.ldif` and remediate the misconfigured/drifted setting so that it enforces **`uid=etl,ou=users`**.
- Preserve the rest of the existing file structure and verify the change before grading.
