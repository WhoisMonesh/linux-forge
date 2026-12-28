```bash
grep -n 'LEGACY_DRIFT_NW072' /etc/coredns/conf.d/bridge.corefile
sed -i 's|LEGACY_DRIFT_NW072|bridge.local:53|g' /etc/coredns/conf.d/bridge.corefile
cat /etc/coredns/conf.d/bridge.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/bridge.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
