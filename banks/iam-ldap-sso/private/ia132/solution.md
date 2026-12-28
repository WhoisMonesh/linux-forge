```bash
grep -n 'legacy_group_ia132' /etc/sssd/conf.d/auto.conf
sed -i 's|legacy_group_ia132|[domain/auto.internal]|g' /etc/sssd/conf.d/auto.conf
chmod 0600 /etc/sssd/conf.d/auto.conf
cat /etc/sssd/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/auto.conf` contained a drifted/misconfigured value (`legacy_group_ia132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
