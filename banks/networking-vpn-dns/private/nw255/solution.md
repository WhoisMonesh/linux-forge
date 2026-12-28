```bash
grep -n 'LEGACY_DRIFT_NW255' /etc/nftables.d/cipher.nft
sed -i 's|LEGACY_DRIFT_NW255|table inet cipher_filter|g' /etc/nftables.d/cipher.nft
cat /etc/nftables.d/cipher.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/cipher.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
