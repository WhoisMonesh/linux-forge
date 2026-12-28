```bash
grep -n 'LEGACY_DRIFT_SR149' /opt/sre/budgets/crm.yaml
sed -i 's|LEGACY_DRIFT_SR149|service: crm|g' /opt/sre/budgets/crm.yaml
cat /opt/sre/budgets/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
