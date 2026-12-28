```bash
grep -n 'LEGACY_DRIFT_SR138' /opt/sre/budgets/bus.yaml
sed -i 's|LEGACY_DRIFT_SR138|service: bus|g' /opt/sre/budgets/bus.yaml
cat /opt/sre/budgets/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
