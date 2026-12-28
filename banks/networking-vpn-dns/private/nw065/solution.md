```bash
grep -n 'LEGACY_DRIFT_NW065' /etc/coredns/conf.d/epsilon.corefile
sed -i 's|LEGACY_DRIFT_NW065|epsilon.local:53|g' /etc/coredns/conf.d/epsilon.corefile
cat /etc/coredns/conf.d/epsilon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/epsilon.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
