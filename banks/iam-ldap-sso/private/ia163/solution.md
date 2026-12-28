```bash
grep -n 'legacy_group_ia163' /etc/sssd/conf.d/flow.conf
sed -i 's|legacy_group_ia163|[domain/flow.internal]|g' /etc/sssd/conf.d/flow.conf
chmod 0600 /etc/sssd/conf.d/flow.conf
cat /etc/sssd/conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/flow.conf` contained a drifted/misconfigured value (`legacy_group_ia163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
