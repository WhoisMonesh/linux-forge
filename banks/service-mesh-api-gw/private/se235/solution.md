```bash
grep -n 'LEGACY_DRIFT_SE235' /etc/kong/routes/hr.yaml
sed -i 's|LEGACY_DRIFT_SE235|name: hr-svc|g' /etc/kong/routes/hr.yaml
cat /etc/kong/routes/hr.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
