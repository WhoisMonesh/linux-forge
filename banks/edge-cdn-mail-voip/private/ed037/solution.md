```bash
grep -n 'old_relay_target' /etc/postfix/maps/fin.cf
sed -i 's|old_relay_target|fin.corp.internal|g' /etc/postfix/maps/fin.cf
cat /etc/postfix/maps/fin.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/fin.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
