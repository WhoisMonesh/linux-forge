Inspect `/etc/nftables.d/lens.nft` first to locate the drifted setting. Update the line so it enforces `table inet lens_filter` without deleting the rest of the file.
