```bash
grep -n 'LEGACY_DRIFT_NW120' /etc/coredns/conf.d/peak.corefile
sed -i 's|LEGACY_DRIFT_NW120|peak.local:53|g' /etc/coredns/conf.d/peak.corefile
cat /etc/coredns/conf.d/peak.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/peak.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
