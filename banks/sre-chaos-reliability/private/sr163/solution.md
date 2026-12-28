```bash
grep -n 'LEGACY_DRIFT_SR163' /opt/sre/budgets/flow.yaml
sed -i 's|LEGACY_DRIFT_SR163|service: flow|g' /opt/sre/budgets/flow.yaml
cat /opt/sre/budgets/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
