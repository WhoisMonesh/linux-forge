```bash
grep -n 'table inet old_filter' /etc/nftables.d/oasis.nft
sed -i 's|table inet old_filter|table inet oasis_filter|g' /etc/nftables.d/oasis.nft
cat /etc/nftables.d/oasis.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/oasis.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
