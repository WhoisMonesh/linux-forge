```bash
grep -n 'LEGACY_DRIFT_SE207' /etc/kong/routes/ci.yaml
sed -i 's|LEGACY_DRIFT_SE207|name: ci-svc|g' /etc/kong/routes/ci.yaml
cat /etc/kong/routes/ci.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
