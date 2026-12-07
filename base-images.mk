# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:04d8a06ee80609f6cb0d0648a9e7862176077ae56b610cacc5c49971eb45dd6c
BASE_IMAGE_DIGEST_3.22-r22 := sha256:ef64d845ababa42af6c0a71f5661749cf6f3a832176a2d374e515a7875b31d10
BASE_IMAGE_DIGEST_3.23 := sha256:6d28f010f45ff02b29c49065d35b367308f38cbab2f628fe346c5d86855153ca
BASE_IMAGE_DIGEST_3.23-r22 := sha256:384c9d7cb261dded16569c5e104257272a4cf67d551c7027f056ab25560d96c6

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
