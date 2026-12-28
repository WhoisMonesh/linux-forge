```bash
grep -n 'LEGACY_DRIFT_ED012' /etc/postfix/maps/blob.cf
sed -i 's|LEGACY_DRIFT_ED012|blob.corp.internal|g' /etc/postfix/maps/blob.cf
cat /etc/postfix/maps/blob.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/blob.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
