```bash
grep -n 'LEGACY_DRIFT_SR131' /opt/sre/budgets/auth.yaml
sed -i 's|LEGACY_DRIFT_SR131|service: auth|g' /opt/sre/budgets/auth.yaml
cat /opt/sre/budgets/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
