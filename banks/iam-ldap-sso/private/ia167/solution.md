```bash
grep -n 'legacy_group_ia167' /etc/sssd/conf.d/git.conf
sed -i 's|legacy_group_ia167|[domain/git.internal]|g' /etc/sssd/conf.d/git.conf
chmod 0600 /etc/sssd/conf.d/git.conf
cat /etc/sssd/conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/git.conf` contained a drifted/misconfigured value (`legacy_group_ia167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
