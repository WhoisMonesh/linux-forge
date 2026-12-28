```bash
grep -n 'legacy_group_ia127' /etc/sssd/conf.d/alert.conf
sed -i 's|legacy_group_ia127|[domain/alert.internal]|g' /etc/sssd/conf.d/alert.conf
chmod 0600 /etc/sssd/conf.d/alert.conf
cat /etc/sssd/conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/alert.conf` contained a drifted/misconfigured value (`legacy_group_ia127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
