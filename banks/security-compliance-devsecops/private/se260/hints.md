Inspect `/etc/vault/policies/blob.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/blob/*` without deleting the rest of the file.
