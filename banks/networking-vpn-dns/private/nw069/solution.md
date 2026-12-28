```bash
grep -n 'LEGACY_DRIFT_NW069' /etc/coredns/conf.d/apex.corefile
sed -i 's|LEGACY_DRIFT_NW069|apex.local:53|g' /etc/coredns/conf.d/apex.corefile
cat /etc/coredns/conf.d/apex.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/apex.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
