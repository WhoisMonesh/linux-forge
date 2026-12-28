```bash
grep -n 'LEGACY_DRIFT_SE225' /etc/kong/routes/flow.yaml
sed -i 's|LEGACY_DRIFT_SE225|name: flow-svc|g' /etc/kong/routes/flow.yaml
cat /etc/kong/routes/flow.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
