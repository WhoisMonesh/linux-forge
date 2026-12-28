```bash
grep -n 'legacy_group_ia179' /etc/sssd/conf.d/job.conf
sed -i 's|legacy_group_ia179|[domain/job.internal]|g' /etc/sssd/conf.d/job.conf
chmod 0600 /etc/sssd/conf.d/job.conf
cat /etc/sssd/conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/job.conf` contained a drifted/misconfigured value (`legacy_group_ia179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
