```bash
grep -n 'LEGACY_DRIFT_ED060' /etc/postfix/maps/map.cf
sed -i 's|LEGACY_DRIFT_ED060|map.corp.internal|g' /etc/postfix/maps/map.cf
cat /etc/postfix/maps/map.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/map.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
