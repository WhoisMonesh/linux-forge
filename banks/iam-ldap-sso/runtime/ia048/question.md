# LDAP OU/User LDIF: hook (ldap)

Configuration drift was detected during routine verification for **`LDAP OU/User LDIF: hook (ldap)`**. A full configuration file is already staged at **`/etc/ldap/ldif/hook.ldif`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ldap/ldif/hook.ldif` and remediate the misconfigured/drifted setting so that it enforces **`uid=hook,ou=users`**.
- Preserve the rest of the existing file structure and verify the change before grading.
