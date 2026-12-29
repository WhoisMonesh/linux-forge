```bash
grep -n 'old_relay_target' /etc/postfix/maps/file.cf
sed -i 's|old_relay_target|file.corp.internal|g' /etc/postfix/maps/file.cf
cat /etc/postfix/maps/file.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/file.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
