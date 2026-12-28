```bash
grep -n 'legacy_group_ia164' /etc/sssd/conf.d/form.conf
sed -i 's|legacy_group_ia164|[domain/form.internal]|g' /etc/sssd/conf.d/form.conf
chmod 0600 /etc/sssd/conf.d/form.conf
cat /etc/sssd/conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/form.conf` contained a drifted/misconfigured value (`legacy_group_ia164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
