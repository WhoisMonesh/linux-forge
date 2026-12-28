#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/form.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-form-cha | sre-chaos-reliability/sr040)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR040
spec:
  action: pod-kill
  mode: one
EOF
