```bash
grep -n 'LEGACY_DRIFT_SR162' /opt/sre/budgets/flag.yaml
sed -i 's|LEGACY_DRIFT_SR162|service: flag|g' /opt/sre/budgets/flag.yaml
cat /opt/sre/budgets/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
