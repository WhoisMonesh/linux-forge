```bash
grep -n 'legacy_group_ia186' /etc/sssd/conf.d/meta.conf
sed -i 's|legacy_group_ia186|[domain/meta.internal]|g' /etc/sssd/conf.d/meta.conf
chmod 0600 /etc/sssd/conf.d/meta.conf
cat /etc/sssd/conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/meta.conf` contained a drifted/misconfigured value (`legacy_group_ia186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
