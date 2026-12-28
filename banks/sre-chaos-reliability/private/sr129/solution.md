```bash
grep -n 'LEGACY_DRIFT_SR129' /opt/sre/budgets/app.yaml
sed -i 's|LEGACY_DRIFT_SR129|service: app|g' /opt/sre/budgets/app.yaml
cat /opt/sre/budgets/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
