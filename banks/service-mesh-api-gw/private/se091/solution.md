```bash
grep -n 'LEGACY_DRIFT_SE091' /opt/mesh/mtls/pa-dns.yaml
sed -i 's|LEGACY_DRIFT_SE091|name: dns-strict|g' /opt/mesh/mtls/pa-dns.yaml
cat /opt/mesh/mtls/pa-dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
