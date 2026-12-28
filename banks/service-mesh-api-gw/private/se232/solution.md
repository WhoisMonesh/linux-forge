```bash
grep -n 'LEGACY_DRIFT_SE232' /etc/kong/routes/gw.yaml
sed -i 's|LEGACY_DRIFT_SE232|name: gw-svc|g' /etc/kong/routes/gw.yaml
cat /etc/kong/routes/gw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
