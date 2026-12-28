```bash
grep -n 'LEGACY_DRIFT_NW071' /etc/coredns/conf.d/beacon.corefile
sed -i 's|LEGACY_DRIFT_NW071|beacon.local:53|g' /etc/coredns/conf.d/beacon.corefile
cat /etc/coredns/conf.d/beacon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/beacon.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
