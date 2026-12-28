```bash
grep -n 'LEGACY_DRIFT_NW297' /etc/nftables.d/orbit.nft
sed -i 's|LEGACY_DRIFT_NW297|table inet orbit_filter|g' /etc/nftables.d/orbit.nft
cat /etc/nftables.d/orbit.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/orbit.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
