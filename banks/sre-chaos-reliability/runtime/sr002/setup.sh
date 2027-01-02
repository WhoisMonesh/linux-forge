#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/adm.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-adm-chao | sre-chaos-reliability/sr002)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
