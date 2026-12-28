```bash
grep -n 'legacy_group_ia170' /etc/sssd/conf.d/gw.conf
sed -i 's|legacy_group_ia170|[domain/gw.internal]|g' /etc/sssd/conf.d/gw.conf
chmod 0600 /etc/sssd/conf.d/gw.conf
cat /etc/sssd/conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/gw.conf` contained a drifted/misconfigured value (`legacy_group_ia170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
