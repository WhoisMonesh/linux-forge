```bash
grep -n 'LEGACY_DRIFT_FI153' /opt/idp/keda/dns.yaml
sed -i 's|LEGACY_DRIFT_FI153|name: dns-scale|g' /opt/idp/keda/dns.yaml
cat /opt/idp/keda/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
