```bash
grep -n 'LEGACY_DRIFT_NW278' /etc/nftables.d/jet.nft
sed -i 's|LEGACY_DRIFT_NW278|table inet jet_filter|g' /etc/nftables.d/jet.nft
cat /etc/nftables.d/jet.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/jet.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
