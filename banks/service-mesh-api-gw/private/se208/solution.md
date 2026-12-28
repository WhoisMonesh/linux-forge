```bash
grep -n 'LEGACY_DRIFT_SE208' /etc/kong/routes/cli.yaml
sed -i 's|LEGACY_DRIFT_SE208|name: cli-svc|g' /etc/kong/routes/cli.yaml
cat /etc/kong/routes/cli.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
