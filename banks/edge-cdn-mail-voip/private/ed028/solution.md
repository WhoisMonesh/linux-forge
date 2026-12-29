```bash
grep -n 'old_relay_target' /etc/postfix/maps/db.cf
sed -i 's|old_relay_target|db.corp.internal|g' /etc/postfix/maps/db.cf
cat /etc/postfix/maps/db.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/db.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
