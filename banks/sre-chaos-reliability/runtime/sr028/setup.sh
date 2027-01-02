#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/db.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-db-chaos | sre-chaos-reliability/sr028)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
