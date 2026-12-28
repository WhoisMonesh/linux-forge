```bash
grep -n 'legacy_group_ia160' /etc/sssd/conf.d/file.conf
sed -i 's|legacy_group_ia160|[domain/file.internal]|g' /etc/sssd/conf.d/file.conf
chmod 0600 /etc/sssd/conf.d/file.conf
cat /etc/sssd/conf.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/file.conf` contained a drifted/misconfigured value (`legacy_group_ia160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
