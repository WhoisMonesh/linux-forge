```bash
grep -n 'LEGACY_DRIFT_FI256' /opt/idp/finops/auto.yaml
sed -i 's|LEGACY_DRIFT_FI256|team: auto|g' /opt/idp/finops/auto.yaml
cat /opt/idp/finops/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
