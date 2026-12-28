```bash
grep -n 'legacy_group_ia134' /etc/sssd/conf.d/batch.conf
sed -i 's|legacy_group_ia134|[domain/batch.internal]|g' /etc/sssd/conf.d/batch.conf
chmod 0600 /etc/sssd/conf.d/batch.conf
cat /etc/sssd/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/batch.conf` contained a drifted/misconfigured value (`legacy_group_ia134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
