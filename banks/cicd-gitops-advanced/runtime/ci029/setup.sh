#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/frost
cat <<'EOF' > /opt/gitops/gitlab/frost/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-frost | cicd-gitops-advanced/ci029)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing frost
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
