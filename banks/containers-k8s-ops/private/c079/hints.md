Inspect `/opt/k8s/poddisruptionbudget-api-pdb.yaml` first to locate the drifted setting. Update the line so it enforces `kind: PodDisruptionBudget` without deleting the rest of the file.
