```bash
grep -n 'legacy_group_ia135' /etc/sssd/conf.d/bill.conf
sed -i 's|legacy_group_ia135|[domain/bill.internal]|g' /etc/sssd/conf.d/bill.conf
chmod 0600 /etc/sssd/conf.d/bill.conf
cat /etc/sssd/conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/bill.conf` contained a drifted/misconfigured value (`legacy_group_ia135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
