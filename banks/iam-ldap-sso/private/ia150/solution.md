```bash
grep -n 'legacy_group_ia150' /etc/sssd/conf.d/cron.conf
sed -i 's|legacy_group_ia150|[domain/cron.internal]|g' /etc/sssd/conf.d/cron.conf
chmod 0600 /etc/sssd/conf.d/cron.conf
cat /etc/sssd/conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/cron.conf` contained a drifted/misconfigured value (`legacy_group_ia150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
