#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/exp.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-exp-chao | sre-chaos-reliability/sr034)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
