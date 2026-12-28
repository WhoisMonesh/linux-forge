# Nightly LDAP Directory Sync Cron

Configuration drift was detected during routine verification for **`Nightly LDAP Directory Sync Cron`**. A full configuration file is already staged at **`/etc/cron.d/ldap-sync`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/ldap-sync` and remediate the misconfigured/drifted setting so that it enforces **`15 2 * * * root /usr/local/bin/ldap-sync.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
