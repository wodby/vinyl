# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:220ae222e38dc642e1c7a3c6c7a4ebbaea1fd2295dabcc3f6b829d930950ffdf
BASE_IMAGE_DIGEST_3.22-r23 := sha256:7f769cc11f032ccdf05e614314e0490c0383850cb1588e8a8f93b4bfbae51524
BASE_IMAGE_DIGEST_3.23 := sha256:46231f770ccb1f0a5b7aefa0f032ec396e2c75f050daa2de89cb2ca17b15e5fa
BASE_IMAGE_DIGEST_3.23-r23 := sha256:0b40e6b16ff93d73be947440a86978d46838367c85078b599872d26485030426

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
