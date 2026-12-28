```bash
grep -n 'LEGACY_DRIFT_ED007' /etc/postfix/maps/auth.cf
sed -i 's|LEGACY_DRIFT_ED007|auth.corp.internal|g' /etc/postfix/maps/auth.cf
cat /etc/postfix/maps/auth.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/auth.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
