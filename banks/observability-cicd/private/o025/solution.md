```bash
grep -n 'LEGACY_DRIFT_O025' /opt/logging/nginx-error.yml
sed -i 's|LEGACY_DRIFT_O025|name: nginx-error|g' /opt/logging/nginx-error.yml
cat /opt/logging/nginx-error.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/nginx-error.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
