```bash
grep -n 'LEGACY_DRIFT_ED023' /etc/postfix/maps/cms.cf
sed -i 's|LEGACY_DRIFT_ED023|cms.corp.internal|g' /etc/postfix/maps/cms.cf
cat /etc/postfix/maps/cms.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cms.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
