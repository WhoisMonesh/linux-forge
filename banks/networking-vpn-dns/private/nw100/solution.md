```bash
grep -n 'LEGACY_DRIFT_NW100' /etc/coredns/conf.d/kite.corefile
sed -i 's|LEGACY_DRIFT_NW100|kite.local:53|g' /etc/coredns/conf.d/kite.corefile
cat /etc/coredns/conf.d/kite.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/kite.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
