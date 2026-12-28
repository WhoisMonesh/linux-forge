```bash
grep -n 'LEGACY_DRIFT_SE197' /etc/kong/routes/bill.yaml
sed -i 's|LEGACY_DRIFT_SE197|name: bill-svc|g' /etc/kong/routes/bill.yaml
cat /etc/kong/routes/bill.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
