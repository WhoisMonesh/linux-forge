```bash
grep -n 'legacy_accept_all_rule' /etc/coredns/conf.d/granite.corefile
sed -i 's|legacy_accept_all_rule|granite.local:53|g' /etc/coredns/conf.d/granite.corefile
cat /etc/coredns/conf.d/granite.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/granite.corefile` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
