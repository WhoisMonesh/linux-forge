```bash
grep -n 'LEGACY_DRIFT_NW111' /etc/coredns/conf.d/nexus.corefile
sed -i 's|LEGACY_DRIFT_NW111|nexus.local:53|g' /etc/coredns/conf.d/nexus.corefile
cat /etc/coredns/conf.d/nexus.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/nexus.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
