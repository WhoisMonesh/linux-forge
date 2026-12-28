```bash
grep -n 'LEGACY_DRIFT_SE217' /etc/kong/routes/edge.yaml
sed -i 's|LEGACY_DRIFT_SE217|name: edge-svc|g' /etc/kong/routes/edge.yaml
cat /etc/kong/routes/edge.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
