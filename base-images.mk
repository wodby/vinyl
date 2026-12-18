# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:c74da0036ddb5e0621bd92e5b328bbe63195e488ad4b8a74474eabf59bbcb1ac
BASE_IMAGE_DIGEST_3.22-r26 := sha256:b0916f744cf636a60524d05a6c0b9cada963dcee5962ac15992fbd4d52f54400
BASE_IMAGE_DIGEST_3.23 := sha256:d398e0b0c9868bf71876a2fc5365c906c3737babe4234f08f9a502a03592c17a
BASE_IMAGE_DIGEST_3.23-r26 := sha256:2f70e19134027415a4295af74c0e9e0ea382e833935c2532b607901e7bbfbda1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
