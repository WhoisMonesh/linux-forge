Inspect `/etc/vault/policies/ci.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/ci/*` without deleting the rest of the file.
