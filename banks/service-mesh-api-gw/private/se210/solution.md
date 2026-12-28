```bash
grep -n 'LEGACY_DRIFT_SE210' /etc/kong/routes/core.yaml
sed -i 's|LEGACY_DRIFT_SE210|name: core-svc|g' /etc/kong/routes/core.yaml
cat /etc/kong/routes/core.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
