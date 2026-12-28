```bash
grep -n 'LEGACY_DRIFT_SR180' /opt/sre/budgets/key.yaml
sed -i 's|LEGACY_DRIFT_SR180|service: key|g' /opt/sre/budgets/key.yaml
cat /opt/sre/budgets/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
