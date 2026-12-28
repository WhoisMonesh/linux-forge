```bash
grep -n 'LEGACY_DRIFT_SE204' /etc/kong/routes/cdn.yaml
sed -i 's|LEGACY_DRIFT_SE204|name: cdn-svc|g' /etc/kong/routes/cdn.yaml
cat /etc/kong/routes/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
