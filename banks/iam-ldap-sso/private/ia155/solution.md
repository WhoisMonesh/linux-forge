```bash
grep -n 'legacy_group_ia155' /etc/sssd/conf.d/edge.conf
sed -i 's|legacy_group_ia155|[domain/edge.internal]|g' /etc/sssd/conf.d/edge.conf
chmod 0600 /etc/sssd/conf.d/edge.conf
cat /etc/sssd/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/edge.conf` contained a drifted/misconfigured value (`legacy_group_ia155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
