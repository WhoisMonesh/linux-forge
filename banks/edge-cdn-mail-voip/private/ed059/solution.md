```bash
grep -n 'LEGACY_DRIFT_ED059' /etc/postfix/maps/mail.cf
sed -i 's|LEGACY_DRIFT_ED059|mail.corp.internal|g' /etc/postfix/maps/mail.cf
cat /etc/postfix/maps/mail.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/mail.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
