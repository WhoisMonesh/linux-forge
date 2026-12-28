```bash
grep -n 'LEGACY_DRIFT_SR157' /opt/sre/budgets/evt.yaml
sed -i 's|LEGACY_DRIFT_SR157|service: evt|g' /opt/sre/budgets/evt.yaml
cat /opt/sre/budgets/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
