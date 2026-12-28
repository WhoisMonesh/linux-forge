```bash
grep -n 'LEGACY_DRIFT_FI270' /opt/idp/finops/cli.yaml
sed -i 's|LEGACY_DRIFT_FI270|team: cli|g' /opt/idp/finops/cli.yaml
cat /opt/idp/finops/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
