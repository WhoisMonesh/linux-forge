```bash
grep -n 'LEGACY_DRIFT_SE221' /etc/kong/routes/fed.yaml
sed -i 's|LEGACY_DRIFT_SE221|name: fed-svc|g' /etc/kong/routes/fed.yaml
cat /etc/kong/routes/fed.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
