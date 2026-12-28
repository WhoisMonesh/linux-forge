```bash
grep -n 'LEGACY_DRIFT_ED241' /etc/cloudflared/conf.d/job.yml
sed -i 's|LEGACY_DRIFT_ED241|job.edge.example.com|g' /etc/cloudflared/conf.d/job.yml
cat /etc/cloudflared/conf.d/job.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/job.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
