Inspect `/etc/nftables.d/cipher.nft` first to locate the drifted setting. Update the line so it enforces `table inet cipher_filter` without deleting the rest of the file.
