```bash
grep -n 'LEGACY_DRIFT_ED040' /etc/postfix/maps/form.cf
sed -i 's|LEGACY_DRIFT_ED040|form.corp.internal|g' /etc/postfix/maps/form.cf
cat /etc/postfix/maps/form.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/form.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
