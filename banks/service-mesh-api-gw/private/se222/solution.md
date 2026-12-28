```bash
grep -n 'LEGACY_DRIFT_SE222' /etc/kong/routes/file.yaml
sed -i 's|LEGACY_DRIFT_SE222|name: file-svc|g' /etc/kong/routes/file.yaml
cat /etc/kong/routes/file.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
