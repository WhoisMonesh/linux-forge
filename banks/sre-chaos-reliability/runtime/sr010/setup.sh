#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/batch.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-batch-ch | sre-chaos-reliability/sr010)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR010
spec:
  action: pod-kill
  mode: one
EOF
