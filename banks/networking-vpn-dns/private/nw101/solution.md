```bash
grep -n 'LEGACY_DRIFT_NW101' /etc/coredns/conf.d/lantern.corefile
sed -i 's|LEGACY_DRIFT_NW101|lantern.local:53|g' /etc/coredns/conf.d/lantern.corefile
cat /etc/coredns/conf.d/lantern.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/lantern.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
