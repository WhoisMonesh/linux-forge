```bash
grep -n 'LEGACY_DRIFT_NW281' /etc/nftables.d/lantern.nft
sed -i 's|LEGACY_DRIFT_NW281|table inet lantern_filter|g' /etc/nftables.d/lantern.nft
cat /etc/nftables.d/lantern.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/lantern.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
