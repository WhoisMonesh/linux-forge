```bash
grep -n 'LEGACY_DRIFT_ED039' /etc/postfix/maps/flow.cf
sed -i 's|LEGACY_DRIFT_ED039|flow.corp.internal|g' /etc/postfix/maps/flow.cf
cat /etc/postfix/maps/flow.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/flow.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
