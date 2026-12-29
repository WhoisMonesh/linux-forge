```bash
grep -n 'old_relay_target' /etc/postfix/maps/auth.cf
sed -i 's|old_relay_target|auth.corp.internal|g' /etc/postfix/maps/auth.cf
cat /etc/postfix/maps/auth.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/auth.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
