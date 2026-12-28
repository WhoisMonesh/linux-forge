```bash
grep -n 'LEGACY_DRIFT_SE244' /etc/kong/routes/log.yaml
sed -i 's|LEGACY_DRIFT_SE244|name: log-svc|g' /etc/kong/routes/log.yaml
cat /etc/kong/routes/log.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
