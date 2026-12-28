```bash
grep -n 'LEGACY_DRIFT_FI289' /opt/idp/finops/fw.yaml
sed -i 's|LEGACY_DRIFT_FI289|team: fw|g' /opt/idp/finops/fw.yaml
cat /opt/idp/finops/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
