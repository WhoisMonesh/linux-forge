```bash
grep -n 'LEGACY_DRIFT_FI283' /opt/idp/finops/fed.yaml
sed -i 's|LEGACY_DRIFT_FI283|team: fed|g' /opt/idp/finops/fed.yaml
cat /opt/idp/finops/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
