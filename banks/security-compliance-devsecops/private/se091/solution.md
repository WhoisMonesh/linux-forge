```bash
grep -n 'LEGACY_DRIFT_SE091' /opt/devsec/kyverno/dns.yaml
sed -i 's|LEGACY_DRIFT_SE091|name: enforce-dns|g' /opt/devsec/kyverno/dns.yaml
cat /opt/devsec/kyverno/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
