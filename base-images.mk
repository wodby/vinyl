# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:3dbc9e8abab2e0756dfb700f5846c545c3e971c0defaedd7d83627bebc0be9fb
BASE_IMAGE_DIGEST_3.22-r23 := sha256:7f769cc11f032ccdf05e614314e0490c0383850cb1588e8a8f93b4bfbae51524
BASE_IMAGE_DIGEST_3.23 := sha256:ee388a003a1d326b36576ba0e26d1da8ff75dc3c0b47ae0c35baacdbf1771e9c
BASE_IMAGE_DIGEST_3.23-r23 := sha256:0b40e6b16ff93d73be947440a86978d46838367c85078b599872d26485030426

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
