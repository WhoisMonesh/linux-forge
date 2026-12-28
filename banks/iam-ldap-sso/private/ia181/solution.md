```bash
grep -n 'legacy_group_ia181' /etc/sssd/conf.d/kiosk.conf
sed -i 's|legacy_group_ia181|[domain/kiosk.internal]|g' /etc/sssd/conf.d/kiosk.conf
chmod 0600 /etc/sssd/conf.d/kiosk.conf
cat /etc/sssd/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/kiosk.conf` contained a drifted/misconfigured value (`legacy_group_ia181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
