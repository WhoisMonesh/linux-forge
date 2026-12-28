Inspect `/etc/vault/policies/key.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/key/*` without deleting the rest of the file.
