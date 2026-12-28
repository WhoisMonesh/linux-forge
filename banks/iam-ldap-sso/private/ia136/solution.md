```bash
grep -n 'legacy_group_ia136' /etc/sssd/conf.d/blob.conf
sed -i 's|legacy_group_ia136|[domain/blob.internal]|g' /etc/sssd/conf.d/blob.conf
chmod 0600 /etc/sssd/conf.d/blob.conf
cat /etc/sssd/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/blob.conf` contained a drifted/misconfigured value (`legacy_group_ia136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
