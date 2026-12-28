```bash
grep -n 'LEGACY_DRIFT_ED046' /etc/postfix/maps/gw.cf
sed -i 's|LEGACY_DRIFT_ED046|gw.corp.internal|g' /etc/postfix/maps/gw.cf
cat /etc/postfix/maps/gw.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/gw.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
