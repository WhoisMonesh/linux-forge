```bash
grep -n 'LEGACY_DRIFT_SR171' /opt/sre/budgets/ha.yaml
sed -i 's|LEGACY_DRIFT_SR171|service: ha|g' /opt/sre/budgets/ha.yaml
cat /opt/sre/budgets/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
