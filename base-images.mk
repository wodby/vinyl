# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:a2551924c80e7851c980a5ceea8d831794cedf4a7eeafb3effcee159f818ebcf
BASE_IMAGE_DIGEST_3.22-r23 := sha256:7f769cc11f032ccdf05e614314e0490c0383850cb1588e8a8f93b4bfbae51524
BASE_IMAGE_DIGEST_3.23 := sha256:d8bf4430999c6b9f13a5f2846b46a4893c87656b6c37083a8bb638bf5da4b170
BASE_IMAGE_DIGEST_3.23-r23 := sha256:0b40e6b16ff93d73be947440a86978d46838367c85078b599872d26485030426

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
