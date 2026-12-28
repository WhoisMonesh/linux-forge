```bash
grep -n 'LEGACY_DRIFT_SR178' /opt/sre/budgets/inv.yaml
sed -i 's|LEGACY_DRIFT_SR178|service: inv|g' /opt/sre/budgets/inv.yaml
cat /opt/sre/budgets/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
