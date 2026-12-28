```bash
grep -n 'LEGACY_DRIFT_ED236' /etc/cloudflared/conf.d/iam.yml
sed -i 's|LEGACY_DRIFT_ED236|iam.edge.example.com|g' /etc/cloudflared/conf.d/iam.yml
cat /etc/cloudflared/conf.d/iam.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/iam.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
