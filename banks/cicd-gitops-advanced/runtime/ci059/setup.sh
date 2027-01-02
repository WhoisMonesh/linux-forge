#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/oxide
cat <<'EOF' > /opt/gitops/gitlab/oxide/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-oxide | cicd-gitops-advanced/ci059)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing oxide
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
