```bash
grep -n 'LEGACY_DRIFT_ED203' /etc/cloudflared/conf.d/cart.yml
sed -i 's|LEGACY_DRIFT_ED203|cart.edge.example.com|g' /etc/cloudflared/conf.d/cart.yml
cat /etc/cloudflared/conf.d/cart.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cart.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
