```bash
grep -n 'LEGACY_DRIFT_FI084' /opt/idp/crossplane/cli.yaml
sed -i 's|LEGACY_DRIFT_FI084|name: cli-db|g' /opt/idp/crossplane/cli.yaml
cat /opt/idp/crossplane/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
