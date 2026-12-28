```bash
grep -n 'LEGACY_DRIFT_NW110' /etc/coredns/conf.d/meteor.corefile
sed -i 's|LEGACY_DRIFT_NW110|meteor.local:53|g' /etc/coredns/conf.d/meteor.corefile
cat /etc/coredns/conf.d/meteor.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/meteor.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
