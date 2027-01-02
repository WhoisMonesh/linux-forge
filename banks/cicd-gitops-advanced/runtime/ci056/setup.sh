#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/onyx
cat <<'EOF' > /opt/gitops/gitlab/onyx/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-onyx | cicd-gitops-advanced/ci056)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing onyx
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
