#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/fed.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-fed-chao | sre-chaos-reliability/sr035)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR035
spec:
  action: pod-kill
  mode: one
EOF
