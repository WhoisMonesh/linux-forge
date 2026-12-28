```bash
grep -n 'LEGACY_DRIFT_ED062' /etc/postfix/maps/meta.cf
sed -i 's|LEGACY_DRIFT_ED062|meta.corp.internal|g' /etc/postfix/maps/meta.cf
cat /etc/postfix/maps/meta.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/meta.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
