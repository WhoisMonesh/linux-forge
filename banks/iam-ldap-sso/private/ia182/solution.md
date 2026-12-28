```bash
grep -n 'legacy_group_ia182' /etc/sssd/conf.d/log.conf
sed -i 's|legacy_group_ia182|[domain/log.internal]|g' /etc/sssd/conf.d/log.conf
chmod 0600 /etc/sssd/conf.d/log.conf
cat /etc/sssd/conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/log.conf` contained a drifted/misconfigured value (`legacy_group_ia182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
