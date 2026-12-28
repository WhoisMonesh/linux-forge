```bash
grep -n 'legacy_group_ia147' /etc/sssd/conf.d/cms.conf
sed -i 's|legacy_group_ia147|[domain/cms.internal]|g' /etc/sssd/conf.d/cms.conf
chmod 0600 /etc/sssd/conf.d/cms.conf
cat /etc/sssd/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/cms.conf` contained a drifted/misconfigured value (`legacy_group_ia147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
