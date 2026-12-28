```bash
grep -n 'LEGACY_DRIFT_SE219' /etc/kong/routes/evt.yaml
sed -i 's|LEGACY_DRIFT_SE219|name: evt-svc|g' /etc/kong/routes/evt.yaml
cat /etc/kong/routes/evt.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
