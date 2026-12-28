```bash
grep -n 'LEGACY_DRIFT_SE220' /etc/kong/routes/exp.yaml
sed -i 's|LEGACY_DRIFT_SE220|name: exp-svc|g' /etc/kong/routes/exp.yaml
cat /etc/kong/routes/exp.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
