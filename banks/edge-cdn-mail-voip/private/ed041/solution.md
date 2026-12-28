```bash
grep -n 'LEGACY_DRIFT_ED041' /etc/postfix/maps/fw.cf
sed -i 's|LEGACY_DRIFT_ED041|fw.corp.internal|g' /etc/postfix/maps/fw.cf
cat /etc/postfix/maps/fw.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/fw.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
