```bash
grep -n 'LEGACY_DRIFT_SE201' /etc/kong/routes/cache.yaml
sed -i 's|LEGACY_DRIFT_SE201|name: cache-svc|g' /etc/kong/routes/cache.yaml
cat /etc/kong/routes/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
