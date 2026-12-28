```bash
grep -n 'LEGACY_DRIFT_SR176' /opt/sre/budgets/img.yaml
sed -i 's|LEGACY_DRIFT_SR176|service: img|g' /opt/sre/budgets/img.yaml
cat /opt/sre/budgets/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
