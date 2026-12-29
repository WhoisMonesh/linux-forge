#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/bridge
cat <<'EOF' > /opt/gitops/gitlab/bridge/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-bridg | cicd-gitops-advanced/ci012)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing bridge
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
