Inspect `/etc/nftables.d/lantern.nft` first to locate the drifted setting. Update the line so it enforces `table inet lantern_filter` without deleting the rest of the file.
