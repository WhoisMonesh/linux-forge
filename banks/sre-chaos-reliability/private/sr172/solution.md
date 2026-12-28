```bash
grep -n 'LEGACY_DRIFT_SR172' /opt/sre/budgets/hook.yaml
sed -i 's|LEGACY_DRIFT_SR172|service: hook|g' /opt/sre/budgets/hook.yaml
cat /opt/sre/budgets/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
