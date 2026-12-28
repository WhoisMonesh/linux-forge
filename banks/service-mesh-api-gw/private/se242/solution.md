```bash
grep -n 'LEGACY_DRIFT_SE242' /etc/kong/routes/key.yaml
sed -i 's|LEGACY_DRIFT_SE242|name: key-svc|g' /etc/kong/routes/key.yaml
cat /etc/kong/routes/key.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
