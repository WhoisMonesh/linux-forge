```bash
grep -n 'LEGACY_DRIFT_SE277' /etc/apisix/upstreams/dns.yaml
sed -i 's|LEGACY_DRIFT_SE277|id: dns-up|g' /etc/apisix/upstreams/dns.yaml
cat /etc/apisix/upstreams/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
