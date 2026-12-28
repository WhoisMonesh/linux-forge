```bash
grep -n 'LEGACY_DRIFT_SR139' /opt/sre/budgets/cache.yaml
sed -i 's|LEGACY_DRIFT_SR139|service: cache|g' /opt/sre/budgets/cache.yaml
cat /opt/sre/budgets/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
