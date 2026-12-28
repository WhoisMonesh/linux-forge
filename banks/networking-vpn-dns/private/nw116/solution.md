```bash
grep -n 'LEGACY_DRIFT_NW116' /etc/coredns/conf.d/onyx.corefile
sed -i 's|LEGACY_DRIFT_NW116|onyx.local:53|g' /etc/coredns/conf.d/onyx.corefile
cat /etc/coredns/conf.d/onyx.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/onyx.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
