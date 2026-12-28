Inspect `/etc/vault/policies/fw.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/fw/*` without deleting the rest of the file.
