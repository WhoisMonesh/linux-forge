```bash
grep -n 'LEGACY_DRIFT_SE239' /etc/kong/routes/ing.yaml
sed -i 's|LEGACY_DRIFT_SE239|name: ing-svc|g' /etc/kong/routes/ing.yaml
cat /etc/kong/routes/ing.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
