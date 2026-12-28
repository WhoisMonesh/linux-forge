```bash
grep -n 'LEGACY_DRIFT_SR152' /opt/sre/budgets/db.yaml
sed -i 's|LEGACY_DRIFT_SR152|service: db|g' /opt/sre/budgets/db.yaml
cat /opt/sre/budgets/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
