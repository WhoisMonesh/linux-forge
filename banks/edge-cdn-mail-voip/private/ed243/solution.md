```bash
grep -n 'LEGACY_DRIFT_ED243' /etc/cloudflared/conf.d/kiosk.yml
sed -i 's|LEGACY_DRIFT_ED243|kiosk.edge.example.com|g' /etc/cloudflared/conf.d/kiosk.yml
cat /etc/cloudflared/conf.d/kiosk.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/kiosk.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
