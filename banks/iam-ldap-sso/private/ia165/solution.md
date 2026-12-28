```bash
grep -n 'legacy_group_ia165' /etc/sssd/conf.d/fw.conf
sed -i 's|legacy_group_ia165|[domain/fw.internal]|g' /etc/sssd/conf.d/fw.conf
chmod 0600 /etc/sssd/conf.d/fw.conf
cat /etc/sssd/conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/fw.conf` contained a drifted/misconfigured value (`legacy_group_ia165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
