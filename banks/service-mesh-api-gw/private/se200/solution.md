```bash
grep -n 'LEGACY_DRIFT_SE200' /etc/kong/routes/bus.yaml
sed -i 's|LEGACY_DRIFT_SE200|name: bus-svc|g' /etc/kong/routes/bus.yaml
cat /etc/kong/routes/bus.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
