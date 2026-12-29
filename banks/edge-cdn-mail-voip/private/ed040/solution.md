```bash
grep -n 'old_relay_target' /etc/postfix/maps/form.cf
sed -i 's|old_relay_target|form.corp.internal|g' /etc/postfix/maps/form.cf
cat /etc/postfix/maps/form.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/form.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
