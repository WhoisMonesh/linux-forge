```bash
grep -n 'LEGACY_DRIFT_SE227' /etc/kong/routes/fw.yaml
sed -i 's|LEGACY_DRIFT_SE227|name: fw-svc|g' /etc/kong/routes/fw.yaml
cat /etc/kong/routes/fw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
