```bash
grep -n 'LEGACY_DRIFT_SR137' /opt/sre/budgets/boot.yaml
sed -i 's|LEGACY_DRIFT_SR137|service: boot|g' /opt/sre/budgets/boot.yaml
cat /opt/sre/budgets/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
