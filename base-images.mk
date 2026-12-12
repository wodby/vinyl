# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:a9c0be8e9c4a4b7c4e2be9140aeaf870a21dcc472a80a95a61053ecf717e70f2
BASE_IMAGE_DIGEST_3.22-r24 := sha256:654b1464c71e24ce5b5d2d83eb6d47d88c6d979d88faa539427f84f0b848e298
BASE_IMAGE_DIGEST_3.23 := sha256:134c03c40cde7f838a66653aad911be976a9a9a13ead21ca332c47341894a63d
BASE_IMAGE_DIGEST_3.23-r24 := sha256:b8bf97a14602cbcf4608aee198cb42c5debe6abc01df15c9fce5e7583803a349

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
