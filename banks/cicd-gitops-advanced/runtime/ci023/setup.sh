#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/edge
cat <<'EOF' > /opt/gitops/gitlab/edge/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-edge | cicd-gitops-advanced/ci023)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing edge
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
