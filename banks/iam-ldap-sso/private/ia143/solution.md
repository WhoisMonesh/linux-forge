```bash
grep -n 'legacy_group_ia143' /etc/sssd/conf.d/cert.conf
sed -i 's|legacy_group_ia143|[domain/cert.internal]|g' /etc/sssd/conf.d/cert.conf
chmod 0600 /etc/sssd/conf.d/cert.conf
cat /etc/sssd/conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/cert.conf` contained a drifted/misconfigured value (`legacy_group_ia143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
