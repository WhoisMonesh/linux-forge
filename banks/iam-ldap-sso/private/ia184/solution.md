```bash
grep -n 'legacy_group_ia184' /etc/sssd/conf.d/map.conf
sed -i 's|legacy_group_ia184|[domain/map.internal]|g' /etc/sssd/conf.d/map.conf
chmod 0600 /etc/sssd/conf.d/map.conf
cat /etc/sssd/conf.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/map.conf` contained a drifted/misconfigured value (`legacy_group_ia184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
