```bash
grep -n 'LEGACY_DRIFT_SR146' /opt/sre/budgets/cli.yaml
sed -i 's|LEGACY_DRIFT_SR146|service: cli|g' /opt/sre/budgets/cli.yaml
cat /opt/sre/budgets/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
