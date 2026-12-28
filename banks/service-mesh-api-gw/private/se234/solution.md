```bash
grep -n 'LEGACY_DRIFT_SE234' /etc/kong/routes/hook.yaml
sed -i 's|LEGACY_DRIFT_SE234|name: hook-svc|g' /etc/kong/routes/hook.yaml
cat /etc/kong/routes/hook.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
