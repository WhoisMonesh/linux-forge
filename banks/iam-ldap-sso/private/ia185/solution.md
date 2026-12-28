```bash
grep -n 'legacy_group_ia185' /etc/sssd/conf.d/mesh.conf
sed -i 's|legacy_group_ia185|[domain/mesh.internal]|g' /etc/sssd/conf.d/mesh.conf
chmod 0600 /etc/sssd/conf.d/mesh.conf
cat /etc/sssd/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/mesh.conf` contained a drifted/misconfigured value (`legacy_group_ia185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
