```bash
grep -n 'legacy_group_ia148' /etc/sssd/conf.d/core.conf
sed -i 's|legacy_group_ia148|[domain/core.internal]|g' /etc/sssd/conf.d/core.conf
chmod 0600 /etc/sssd/conf.d/core.conf
cat /etc/sssd/conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/core.conf` contained a drifted/misconfigured value (`legacy_group_ia148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
