```bash
grep -n 'LEGACY_DRIFT_SE216' /etc/kong/routes/docs.yaml
sed -i 's|LEGACY_DRIFT_SE216|name: docs-svc|g' /etc/kong/routes/docs.yaml
cat /etc/kong/routes/docs.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
