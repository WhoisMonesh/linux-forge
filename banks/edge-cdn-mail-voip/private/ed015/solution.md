```bash
grep -n 'old_relay_target' /etc/postfix/maps/cache.cf
sed -i 's|old_relay_target|cache.corp.internal|g' /etc/postfix/maps/cache.cf
cat /etc/postfix/maps/cache.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cache.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
