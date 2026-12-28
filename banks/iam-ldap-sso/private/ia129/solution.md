```bash
grep -n 'legacy_group_ia129' /etc/sssd/conf.d/app.conf
sed -i 's|legacy_group_ia129|[domain/app.internal]|g' /etc/sssd/conf.d/app.conf
chmod 0600 /etc/sssd/conf.d/app.conf
cat /etc/sssd/conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/app.conf` contained a drifted/misconfigured value (`legacy_group_ia129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
