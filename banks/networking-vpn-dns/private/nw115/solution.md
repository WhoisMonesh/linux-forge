```bash
grep -n 'LEGACY_DRIFT_NW115' /etc/coredns/conf.d/oasis.corefile
sed -i 's|LEGACY_DRIFT_NW115|oasis.local:53|g' /etc/coredns/conf.d/oasis.corefile
cat /etc/coredns/conf.d/oasis.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/oasis.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
