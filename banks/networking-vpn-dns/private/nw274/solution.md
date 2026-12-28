```bash
grep -n 'LEGACY_DRIFT_NW274' /etc/nftables.d/helix.nft
sed -i 's|LEGACY_DRIFT_NW274|table inet helix_filter|g' /etc/nftables.d/helix.nft
cat /etc/nftables.d/helix.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/helix.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
