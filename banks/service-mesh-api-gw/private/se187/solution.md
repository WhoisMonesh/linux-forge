```bash
grep -n 'LEGACY_DRIFT_SE187' /etc/kong/routes/acct.yaml
sed -i 's|LEGACY_DRIFT_SE187|name: acct-svc|g' /etc/kong/routes/acct.yaml
cat /etc/kong/routes/acct.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
