```bash
grep -n 'LEGACY_DRIFT_ED031' /etc/postfix/maps/edge.cf
sed -i 's|LEGACY_DRIFT_ED031|edge.corp.internal|g' /etc/postfix/maps/edge.cf
cat /etc/postfix/maps/edge.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/edge.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
