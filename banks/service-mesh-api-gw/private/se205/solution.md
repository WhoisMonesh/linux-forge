```bash
grep -n 'LEGACY_DRIFT_SE205' /etc/kong/routes/cert.yaml
sed -i 's|LEGACY_DRIFT_SE205|name: cert-svc|g' /etc/kong/routes/cert.yaml
cat /etc/kong/routes/cert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
