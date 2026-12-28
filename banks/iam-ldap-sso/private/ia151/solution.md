```bash
grep -n 'legacy_group_ia151' /etc/sssd/conf.d/data.conf
sed -i 's|legacy_group_ia151|[domain/data.internal]|g' /etc/sssd/conf.d/data.conf
chmod 0600 /etc/sssd/conf.d/data.conf
cat /etc/sssd/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/data.conf` contained a drifted/misconfigured value (`legacy_group_ia151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
