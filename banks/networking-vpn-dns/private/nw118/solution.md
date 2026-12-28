```bash
grep -n 'LEGACY_DRIFT_NW118' /etc/coredns/conf.d/origin.corefile
sed -i 's|LEGACY_DRIFT_NW118|origin.local:53|g' /etc/coredns/conf.d/origin.corefile
cat /etc/coredns/conf.d/origin.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/origin.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
