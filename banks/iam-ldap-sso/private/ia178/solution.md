```bash
grep -n 'legacy_group_ia178' /etc/sssd/conf.d/inv.conf
sed -i 's|legacy_group_ia178|[domain/inv.internal]|g' /etc/sssd/conf.d/inv.conf
chmod 0600 /etc/sssd/conf.d/inv.conf
cat /etc/sssd/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/inv.conf` contained a drifted/misconfigured value (`legacy_group_ia178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
