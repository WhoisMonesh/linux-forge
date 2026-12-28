```bash
grep -n 'LEGACY_DRIFT_NW257' /etc/nftables.d/cobalt.nft
sed -i 's|LEGACY_DRIFT_NW257|table inet cobalt_filter|g' /etc/nftables.d/cobalt.nft
cat /etc/nftables.d/cobalt.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/cobalt.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
