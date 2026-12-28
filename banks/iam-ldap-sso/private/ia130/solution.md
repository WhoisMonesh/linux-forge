```bash
grep -n 'legacy_group_ia130' /etc/sssd/conf.d/arch.conf
sed -i 's|legacy_group_ia130|[domain/arch.internal]|g' /etc/sssd/conf.d/arch.conf
chmod 0600 /etc/sssd/conf.d/arch.conf
cat /etc/sssd/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/arch.conf` contained a drifted/misconfigured value (`legacy_group_ia130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
