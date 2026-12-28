```bash
grep -n 'LEGACY_DRIFT_SE202' /etc/kong/routes/calc.yaml
sed -i 's|LEGACY_DRIFT_SE202|name: calc-svc|g' /etc/kong/routes/calc.yaml
cat /etc/kong/routes/calc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
