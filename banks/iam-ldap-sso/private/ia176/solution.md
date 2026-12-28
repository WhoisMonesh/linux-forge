```bash
grep -n 'legacy_group_ia176' /etc/sssd/conf.d/img.conf
sed -i 's|legacy_group_ia176|[domain/img.internal]|g' /etc/sssd/conf.d/img.conf
chmod 0600 /etc/sssd/conf.d/img.conf
cat /etc/sssd/conf.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/img.conf` contained a drifted/misconfigured value (`legacy_group_ia176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
