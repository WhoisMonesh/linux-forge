```bash
grep -n 'LEGACY_DRIFT_ED020' /etc/postfix/maps/chat.cf
sed -i 's|LEGACY_DRIFT_ED020|chat.corp.internal|g' /etc/postfix/maps/chat.cf
cat /etc/postfix/maps/chat.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/chat.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
