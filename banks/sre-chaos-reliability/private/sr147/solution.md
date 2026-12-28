```bash
grep -n 'LEGACY_DRIFT_SR147' /opt/sre/budgets/cms.yaml
sed -i 's|LEGACY_DRIFT_SR147|service: cms|g' /opt/sre/budgets/cms.yaml
cat /opt/sre/budgets/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
