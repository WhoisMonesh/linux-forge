```bash
grep -n 'LEGACY_DRIFT_FI255' /opt/idp/finops/auth.yaml
sed -i 's|LEGACY_DRIFT_FI255|team: auth|g' /opt/idp/finops/auth.yaml
cat /opt/idp/finops/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
