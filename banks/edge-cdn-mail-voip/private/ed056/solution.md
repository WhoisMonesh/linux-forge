```bash
grep -n 'old_relay_target' /etc/postfix/maps/key.cf
sed -i 's|old_relay_target|key.corp.internal|g' /etc/postfix/maps/key.cf
cat /etc/postfix/maps/key.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/key.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
