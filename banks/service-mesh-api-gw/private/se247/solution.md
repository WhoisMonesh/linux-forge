```bash
grep -n 'LEGACY_DRIFT_SE247' /etc/kong/routes/mesh.yaml
sed -i 's|LEGACY_DRIFT_SE247|name: mesh-svc|g' /etc/kong/routes/mesh.yaml
cat /etc/kong/routes/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
