```bash
grep -n 'LEGACY_DRIFT_SR142' /opt/sre/budgets/cdn.yaml
sed -i 's|LEGACY_DRIFT_SR142|service: cdn|g' /opt/sre/budgets/cdn.yaml
cat /opt/sre/budgets/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
