```bash
grep -n 'old_relay_target' /etc/postfix/maps/gw.cf
sed -i 's|old_relay_target|gw.corp.internal|g' /etc/postfix/maps/gw.cf
cat /etc/postfix/maps/gw.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/gw.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
