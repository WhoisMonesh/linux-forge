Inspect `/etc/nftables.d/origin.nft` first to locate the drifted setting. Update the line so it enforces `table inet origin_filter` without deleting the rest of the file.
