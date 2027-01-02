```bash
grep -n 'legacy_accept_all_rule' /etc/coredns/conf.d/meadow.corefile
sed -i 's|legacy_accept_all_rule|meadow.local:53|g' /etc/coredns/conf.d/meadow.corefile
cat /etc/coredns/conf.d/meadow.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/meadow.corefile` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
