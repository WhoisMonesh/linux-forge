```bash
grep -n 'legacy_group_ia166' /etc/sssd/conf.d/geo.conf
sed -i 's|legacy_group_ia166|[domain/geo.internal]|g' /etc/sssd/conf.d/geo.conf
chmod 0600 /etc/sssd/conf.d/geo.conf
cat /etc/sssd/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/geo.conf` contained a drifted/misconfigured value (`legacy_group_ia166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
