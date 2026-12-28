```bash
grep -n 'LEGACY_DRIFT_SE223' /etc/kong/routes/fin.yaml
sed -i 's|LEGACY_DRIFT_SE223|name: fin-svc|g' /etc/kong/routes/fin.yaml
cat /etc/kong/routes/fin.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
