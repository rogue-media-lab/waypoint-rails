# Cloudflare R2 (S3-compatible) rejects requests carrying both the Content-MD5
# header Active Storage sends and the CRC32 checksum newer aws-sdk versions
# attach by default ("You can only specify one non-default checksum at a time").
# Tell the SDK to only send checksums when required.
ENV["AWS_REQUEST_CHECKSUM_CALCULATION"] ||= "when_required"
ENV["AWS_RESPONSE_CHECKSUM_VALIDATION"] ||= "when_required"
