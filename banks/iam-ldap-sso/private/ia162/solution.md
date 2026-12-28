```bash
grep -n 'legacy_group_ia162' /etc/sssd/conf.d/flag.conf
sed -i 's|legacy_group_ia162|[domain/flag.internal]|g' /etc/sssd/conf.d/flag.conf
chmod 0600 /etc/sssd/conf.d/flag.conf
cat /etc/sssd/conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/flag.conf` contained a drifted/misconfigured value (`legacy_group_ia162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
