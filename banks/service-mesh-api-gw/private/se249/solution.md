```bash
grep -n 'LEGACY_DRIFT_SE249' /etc/apisix/upstreams/acct.yaml
sed -i 's|LEGACY_DRIFT_SE249|id: acct-up|g' /etc/apisix/upstreams/acct.yaml
cat /etc/apisix/upstreams/acct.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
