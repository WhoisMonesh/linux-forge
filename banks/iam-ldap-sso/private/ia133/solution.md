```bash
grep -n 'unassigned_inv_group' /etc/sssd/conf.d/bak.conf
sed -i 's|unassigned_inv_group|[domain/bak.internal]|g' /etc/sssd/conf.d/bak.conf
chmod 0600 /etc/sssd/conf.d/bak.conf
cat /etc/sssd/conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/bak.conf` contained a drifted/misconfigured value (`unassigned_inv_group`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
