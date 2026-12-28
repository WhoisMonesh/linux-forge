```bash
grep -n 'LEGACY_DRIFT_NW284' /etc/nftables.d/lens.nft
sed -i 's|LEGACY_DRIFT_NW284|table inet lens_filter|g' /etc/nftables.d/lens.nft
cat /etc/nftables.d/lens.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/lens.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
