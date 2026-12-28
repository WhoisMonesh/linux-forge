```bash
grep -n 'LEGACY_DRIFT_NW293' /etc/nftables.d/node.nft
sed -i 's|LEGACY_DRIFT_NW293|table inet node_filter|g' /etc/nftables.d/node.nft
cat /etc/nftables.d/node.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/node.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
