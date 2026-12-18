KMACHINE:generic-amd64 ?= "common-pc-64"

# CVE-2026-145930: drop this patch when the recipe reaches 6.18.68 or later.
# The patch does not apply to 6.18.68, so a bump that keeps it fails do_patch.
SRC_URI:append = " \
    file://tls-set-the-copy-cursor-before-cloning-plaintext.patch;sha256sum=fa7fe018e7b52db32498eb4367e59d346cf12bfcf0d5250aec90dbe514b85a80 \
"
COMPATIBLE_MACHINE = "^(generic-amd64|generic-aarch64)$"
