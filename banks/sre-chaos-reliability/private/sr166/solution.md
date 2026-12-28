```bash
grep -n 'LEGACY_DRIFT_SR166' /opt/sre/budgets/geo.yaml
sed -i 's|LEGACY_DRIFT_SR166|service: geo|g' /opt/sre/budgets/geo.yaml
cat /opt/sre/budgets/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
