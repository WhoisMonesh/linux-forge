```bash
grep -n 'LEGACY_DRIFT_FI306' /opt/idp/finops/log.yaml
sed -i 's|LEGACY_DRIFT_FI306|team: log|g' /opt/idp/finops/log.yaml
cat /opt/idp/finops/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
