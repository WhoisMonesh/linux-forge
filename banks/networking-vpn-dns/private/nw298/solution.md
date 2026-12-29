```bash
grep -n 'table inet old_filter' /etc/nftables.d/origin.nft
sed -i 's|table inet old_filter|table inet origin_filter|g' /etc/nftables.d/origin.nft
cat /etc/nftables.d/origin.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/origin.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
