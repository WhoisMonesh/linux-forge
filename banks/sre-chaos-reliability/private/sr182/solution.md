```bash
grep -n 'LEGACY_DRIFT_SR182' /opt/sre/budgets/log.yaml
sed -i 's|LEGACY_DRIFT_SR182|service: log|g' /opt/sre/budgets/log.yaml
cat /opt/sre/budgets/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
