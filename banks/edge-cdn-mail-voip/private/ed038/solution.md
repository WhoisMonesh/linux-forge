```bash
grep -n 'LEGACY_DRIFT_ED038' /etc/postfix/maps/flag.cf
sed -i 's|LEGACY_DRIFT_ED038|flag.corp.internal|g' /etc/postfix/maps/flag.cf
cat /etc/postfix/maps/flag.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/flag.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
