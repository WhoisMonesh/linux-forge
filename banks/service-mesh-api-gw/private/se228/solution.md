```bash
grep -n 'LEGACY_DRIFT_SE228' /etc/kong/routes/geo.yaml
sed -i 's|LEGACY_DRIFT_SE228|name: geo-svc|g' /etc/kong/routes/geo.yaml
cat /etc/kong/routes/geo.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
