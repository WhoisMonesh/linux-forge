```bash
grep -n 'legacy_group_ia145' /etc/sssd/conf.d/ci.conf
sed -i 's|legacy_group_ia145|[domain/ci.internal]|g' /etc/sssd/conf.d/ci.conf
chmod 0600 /etc/sssd/conf.d/ci.conf
cat /etc/sssd/conf.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/ci.conf` contained a drifted/misconfigured value (`legacy_group_ia145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
