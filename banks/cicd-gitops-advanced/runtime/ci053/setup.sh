#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/node
cat <<'EOF' > /opt/gitops/gitlab/node/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-node | cicd-gitops-advanced/ci053)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
