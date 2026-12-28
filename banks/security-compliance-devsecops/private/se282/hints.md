Inspect `/etc/vault/policies/exp.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/exp/*` without deleting the rest of the file.
