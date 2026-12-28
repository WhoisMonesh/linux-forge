```bash
grep -n 'legacy_group_ia157' /etc/sssd/conf.d/evt.conf
sed -i 's|legacy_group_ia157|[domain/evt.internal]|g' /etc/sssd/conf.d/evt.conf
chmod 0600 /etc/sssd/conf.d/evt.conf
cat /etc/sssd/conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/evt.conf` contained a drifted/misconfigured value (`legacy_group_ia157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
