```bash
grep -n 'LEGACY_DRIFT_SE194' /etc/kong/routes/auto.yaml
sed -i 's|LEGACY_DRIFT_SE194|name: auto-svc|g' /etc/kong/routes/auto.yaml
cat /etc/kong/routes/auto.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
