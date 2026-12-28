Inspect `/etc/nftables.d/cobalt.nft` first to locate the drifted setting. Update the line so it enforces `table inet cobalt_filter` without deleting the rest of the file.
