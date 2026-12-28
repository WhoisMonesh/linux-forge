```bash
grep -n 'LEGACY_DRIFT_ED197' /etc/cloudflared/conf.d/bill.yml
sed -i 's|LEGACY_DRIFT_ED197|bill.edge.example.com|g' /etc/cloudflared/conf.d/bill.yml
cat /etc/cloudflared/conf.d/bill.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/bill.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
