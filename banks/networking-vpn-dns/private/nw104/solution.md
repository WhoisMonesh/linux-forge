```bash
grep -n 'LEGACY_DRIFT_NW104' /etc/coredns/conf.d/lens.corefile
sed -i 's|LEGACY_DRIFT_NW104|lens.local:53|g' /etc/coredns/conf.d/lens.corefile
cat /etc/coredns/conf.d/lens.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/lens.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
