```bash
grep -n 'legacy_group_ia146' /etc/sssd/conf.d/cli.conf
sed -i 's|legacy_group_ia146|[domain/cli.internal]|g' /etc/sssd/conf.d/cli.conf
chmod 0600 /etc/sssd/conf.d/cli.conf
cat /etc/sssd/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/cli.conf` contained a drifted/misconfigured value (`legacy_group_ia146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
