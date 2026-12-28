```bash
grep -n 'LEGACY_DRIFT_ED021' /etc/postfix/maps/ci.cf
sed -i 's|LEGACY_DRIFT_ED021|ci.corp.internal|g' /etc/postfix/maps/ci.cf
cat /etc/postfix/maps/ci.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/ci.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
