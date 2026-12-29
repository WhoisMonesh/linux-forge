#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/comet
cat <<'EOF' > /opt/gitops/gitlab/comet/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-comet | cicd-gitops-advanced/ci018)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing comet
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
