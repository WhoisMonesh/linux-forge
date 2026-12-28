```bash
grep -n 'LEGACY_DRIFT_SR165' /opt/sre/budgets/fw.yaml
sed -i 's|LEGACY_DRIFT_SR165|service: fw|g' /opt/sre/budgets/fw.yaml
cat /opt/sre/budgets/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
