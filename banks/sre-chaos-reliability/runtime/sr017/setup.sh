#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/cart.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-cart-cha | sre-chaos-reliability/sr017)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR017
spec:
  action: pod-kill
  mode: one
EOF
