```bash
grep -n 'legacy_accept_all_rule' /etc/coredns/conf.d/falcon.corefile
sed -i 's|legacy_accept_all_rule|falcon.local:53|g' /etc/coredns/conf.d/falcon.corefile
cat /etc/coredns/conf.d/falcon.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/falcon.corefile` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
