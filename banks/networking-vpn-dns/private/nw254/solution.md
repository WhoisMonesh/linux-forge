```bash
grep -n 'table inet old_filter' /etc/nftables.d/cedar.nft
sed -i 's|table inet old_filter|table inet cedar_filter|g' /etc/nftables.d/cedar.nft
cat /etc/nftables.d/cedar.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/cedar.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
