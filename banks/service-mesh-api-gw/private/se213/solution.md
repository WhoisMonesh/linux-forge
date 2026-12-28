```bash
grep -n 'LEGACY_DRIFT_SE213' /etc/kong/routes/data.yaml
sed -i 's|LEGACY_DRIFT_SE213|name: data-svc|g' /etc/kong/routes/data.yaml
cat /etc/kong/routes/data.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
