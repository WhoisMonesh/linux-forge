```bash
grep -n 'old_relay_target' /etc/postfix/maps/cert.cf
sed -i 's|old_relay_target|cert.corp.internal|g' /etc/postfix/maps/cert.cf
cat /etc/postfix/maps/cert.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cert.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
