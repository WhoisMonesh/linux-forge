```bash
grep -n 'LEGACY_DRIFT_NW117' /etc/coredns/conf.d/orbit.corefile
sed -i 's|LEGACY_DRIFT_NW117|orbit.local:53|g' /etc/coredns/conf.d/orbit.corefile
cat /etc/coredns/conf.d/orbit.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/orbit.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
