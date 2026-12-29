```bash
grep -n 'old_relay_target' /etc/postfix/maps/cli.cf
sed -i 's|old_relay_target|cli.corp.internal|g' /etc/postfix/maps/cli.cf
cat /etc/postfix/maps/cli.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cli.cf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
