```bash
grep -n 'old_relay_target' /etc/postfix/maps/cms.cf
sed -i 's|old_relay_target|cms.corp.internal|g' /etc/postfix/maps/cms.cf
cat /etc/postfix/maps/cms.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cms.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
