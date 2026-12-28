```bash
grep -n 'LEGACY_DRIFT_SR029' /opt/chaos/pod/dns.yaml
sed -i 's|LEGACY_DRIFT_SR029|name: kill-dns|g' /opt/chaos/pod/dns.yaml
cat /opt/chaos/pod/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
