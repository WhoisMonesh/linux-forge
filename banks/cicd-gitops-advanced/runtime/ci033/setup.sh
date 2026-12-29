#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/harbor
cat <<'EOF' > /opt/gitops/gitlab/harbor/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-harbo | cicd-gitops-advanced/ci033)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing harbor
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
