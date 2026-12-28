```bash
grep -n 'legacy_group_ia172' /etc/sssd/conf.d/hook.conf
sed -i 's|legacy_group_ia172|[domain/hook.internal]|g' /etc/sssd/conf.d/hook.conf
chmod 0600 /etc/sssd/conf.d/hook.conf
cat /etc/sssd/conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/hook.conf` contained a drifted/misconfigured value (`legacy_group_ia172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
