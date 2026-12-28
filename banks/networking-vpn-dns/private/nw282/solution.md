```bash
grep -n 'LEGACY_DRIFT_NW282' /etc/nftables.d/lattice.nft
sed -i 's|LEGACY_DRIFT_NW282|table inet lattice_filter|g' /etc/nftables.d/lattice.nft
cat /etc/nftables.d/lattice.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/lattice.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
