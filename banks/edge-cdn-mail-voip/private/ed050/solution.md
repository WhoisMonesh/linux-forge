```bash
grep -n 'LEGACY_DRIFT_ED050' /etc/postfix/maps/iam.cf
sed -i 's|LEGACY_DRIFT_ED050|iam.corp.internal|g' /etc/postfix/maps/iam.cf
cat /etc/postfix/maps/iam.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/iam.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
