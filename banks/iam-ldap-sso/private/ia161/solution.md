```bash
grep -n 'legacy_group_ia161' /etc/sssd/conf.d/fin.conf
sed -i 's|legacy_group_ia161|[domain/fin.internal]|g' /etc/sssd/conf.d/fin.conf
chmod 0600 /etc/sssd/conf.d/fin.conf
cat /etc/sssd/conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/fin.conf` contained a drifted/misconfigured value (`legacy_group_ia161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
