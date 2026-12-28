```bash
grep -n 'legacy_group_ia149' /etc/sssd/conf.d/crm.conf
sed -i 's|legacy_group_ia149|[domain/crm.internal]|g' /etc/sssd/conf.d/crm.conf
chmod 0600 /etc/sssd/conf.d/crm.conf
cat /etc/sssd/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/crm.conf` contained a drifted/misconfigured value (`legacy_group_ia149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
