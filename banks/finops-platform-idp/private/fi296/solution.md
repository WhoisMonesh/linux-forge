```bash
grep -n 'LEGACY_DRIFT_FI296' /opt/idp/finops/hook.yaml
sed -i 's|LEGACY_DRIFT_FI296|team: hook|g' /opt/idp/finops/hook.yaml
cat /opt/idp/finops/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
