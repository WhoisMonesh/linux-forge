```bash
grep -n 'LEGACY_DRIFT_FI254' /opt/idp/finops/arch.yaml
sed -i 's|LEGACY_DRIFT_FI254|team: arch|g' /opt/idp/finops/arch.yaml
cat /opt/idp/finops/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
