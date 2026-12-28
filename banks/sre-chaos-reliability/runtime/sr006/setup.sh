#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/arch.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-arch-cha | sre-chaos-reliability/sr006)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR006
spec:
  action: pod-kill
  mode: one
EOF
