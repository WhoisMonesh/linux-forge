```bash
grep -n 'LEGACY_DRIFT_SE189' /etc/kong/routes/alert.yaml
sed -i 's|LEGACY_DRIFT_SE189|name: alert-svc|g' /etc/kong/routes/alert.yaml
cat /etc/kong/routes/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
