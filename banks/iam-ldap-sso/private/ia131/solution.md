```bash
grep -n 'legacy_group_ia131' /etc/sssd/conf.d/auth.conf
sed -i 's|legacy_group_ia131|[domain/auth.internal]|g' /etc/sssd/conf.d/auth.conf
chmod 0600 /etc/sssd/conf.d/auth.conf
cat /etc/sssd/conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/auth.conf` contained a drifted/misconfigured value (`legacy_group_ia131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
