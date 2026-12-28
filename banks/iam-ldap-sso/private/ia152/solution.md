```bash
grep -n 'legacy_group_ia152' /etc/sssd/conf.d/db.conf
sed -i 's|legacy_group_ia152|[domain/db.internal]|g' /etc/sssd/conf.d/db.conf
chmod 0600 /etc/sssd/conf.d/db.conf
cat /etc/sssd/conf.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/db.conf` contained a drifted/misconfigured value (`legacy_group_ia152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
