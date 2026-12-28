```bash
grep -n 'legacy_group_ia125' /etc/sssd/conf.d/acct.conf
sed -i 's|legacy_group_ia125|[domain/acct.internal]|g' /etc/sssd/conf.d/acct.conf
chmod 0600 /etc/sssd/conf.d/acct.conf
cat /etc/sssd/conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/acct.conf` contained a drifted/misconfigured value (`legacy_group_ia125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
