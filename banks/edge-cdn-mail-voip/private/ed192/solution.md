```bash
grep -n 'LEGACY_DRIFT_ED192' /etc/cloudflared/conf.d/arch.yml
sed -i 's|LEGACY_DRIFT_ED192|arch.edge.example.com|g' /etc/cloudflared/conf.d/arch.yml
cat /etc/cloudflared/conf.d/arch.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/arch.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
