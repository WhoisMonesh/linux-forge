```bash
grep -n 'LEGACY_DRIFT_NW074' /etc/coredns/conf.d/cedar.corefile
sed -i 's|LEGACY_DRIFT_NW074|cedar.local:53|g' /etc/coredns/conf.d/cedar.corefile
cat /etc/coredns/conf.d/cedar.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/cedar.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
