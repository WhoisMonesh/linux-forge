```bash
grep -n 'LEGACY_DRIFT_ED037' /etc/postfix/maps/fin.cf
sed -i 's|LEGACY_DRIFT_ED037|fin.corp.internal|g' /etc/postfix/maps/fin.cf
cat /etc/postfix/maps/fin.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/fin.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
