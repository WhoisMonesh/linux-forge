```bash
grep -n 'LEGACY_DRIFT_SR186' /opt/sre/budgets/meta.yaml
sed -i 's|LEGACY_DRIFT_SR186|service: meta|g' /opt/sre/budgets/meta.yaml
cat /opt/sre/budgets/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
