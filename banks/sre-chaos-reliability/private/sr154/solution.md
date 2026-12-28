```bash
grep -n 'LEGACY_DRIFT_SR154' /opt/sre/budgets/docs.yaml
sed -i 's|LEGACY_DRIFT_SR154|service: docs|g' /opt/sre/budgets/docs.yaml
cat /opt/sre/budgets/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
