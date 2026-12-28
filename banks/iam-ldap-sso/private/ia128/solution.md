```bash
grep -n 'legacy_group_ia128' /etc/sssd/conf.d/api.conf
sed -i 's|legacy_group_ia128|[domain/api.internal]|g' /etc/sssd/conf.d/api.conf
chmod 0600 /etc/sssd/conf.d/api.conf
cat /etc/sssd/conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/api.conf` contained a drifted/misconfigured value (`legacy_group_ia128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
