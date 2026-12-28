```bash
grep -n 'LEGACY_DRIFT_FI215' /opt/idp/karpenter/dns.yaml
sed -i 's|LEGACY_DRIFT_FI215|name: pool-dns|g' /opt/idp/karpenter/dns.yaml
cat /opt/idp/karpenter/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
