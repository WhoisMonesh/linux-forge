```bash
grep -n 'LEGACY_DRIFT_NW096' /etc/coredns/conf.d/iron.corefile
sed -i 's|LEGACY_DRIFT_NW096|iron.local:53|g' /etc/coredns/conf.d/iron.corefile
cat /etc/coredns/conf.d/iron.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/iron.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
