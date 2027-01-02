#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/mesh
cat <<'EOF' > /opt/gitops/gitlab/mesh/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-mesh | cicd-gitops-advanced/ci049)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing mesh
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
