```bash
grep -n 'LEGACY_DRIFT_SE246' /etc/kong/routes/map.yaml
sed -i 's|LEGACY_DRIFT_SE246|name: map-svc|g' /etc/kong/routes/map.yaml
cat /etc/kong/routes/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
