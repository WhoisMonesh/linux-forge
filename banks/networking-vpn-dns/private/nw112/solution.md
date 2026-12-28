```bash
grep -n 'LEGACY_DRIFT_NW112' /etc/coredns/conf.d/nimbus.corefile
sed -i 's|LEGACY_DRIFT_NW112|nimbus.local:53|g' /etc/coredns/conf.d/nimbus.corefile
cat /etc/coredns/conf.d/nimbus.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/nimbus.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
