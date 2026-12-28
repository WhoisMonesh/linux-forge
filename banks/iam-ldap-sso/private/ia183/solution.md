```bash
grep -n 'legacy_group_ia183' /etc/sssd/conf.d/mail.conf
sed -i 's|legacy_group_ia183|[domain/mail.internal]|g' /etc/sssd/conf.d/mail.conf
chmod 0600 /etc/sssd/conf.d/mail.conf
cat /etc/sssd/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/mail.conf` contained a drifted/misconfigured value (`legacy_group_ia183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
