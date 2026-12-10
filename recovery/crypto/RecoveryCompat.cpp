// SPDX-License-Identifier: GPL-3.0-or-later
// PD2196 stock recovery skips per-boot key generation after installing system DE.
#include "partitions.hpp"

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/properties.h>
#include <android-base/unique_fd.h>
#include <fcntl.h>
#include <linux/fscrypt.h>
#include <sys/ioctl.h>
#include <sys/stat.h>

#include <cstring>
#include <string>

extern std::string de_key_raw_ref;
extern "C" bool __real__Z34fscrypt_initialize_systemwide_keysv();

BasePartition* make_partition() {
    return new BasePartition();
}

namespace {

bool existingKey(const char* directory) {
    for (const char* filename : {"encrypted_key", "keymaster_key_blob", "secdiscardable"}) {
        struct stat st {};
        const std::string path = std::string(directory) + "/" + filename;
        if (lstat(path.c_str(), &st) != 0 || !S_ISREG(st.st_mode) || st.st_size <= 0) {
            LOG(ERROR) << "PD2196: required existing key file unavailable: " << path;
            return false;
        }
    }
    return true;
}

bool systemDePresent() {
    if (de_key_raw_ref.size() != FSCRYPT_KEY_IDENTIFIER_SIZE) return false;

    std::string mode;
    if (!android::base::ReadFileToString("/data/unencrypted/mode", &mode) ||
        mode != "aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0") {
        return false;
    }

    std::string disk_ref;
    if (!android::base::ReadFileToString("/data/unencrypted/ref", &disk_ref) ||
        disk_ref != de_key_raw_ref) {
        return false;
    }

    android::base::unique_fd data(open("/data", O_RDONLY | O_DIRECTORY | O_CLOEXEC));
    android::base::unique_fd misc(open("/data/misc", O_RDONLY | O_DIRECTORY | O_CLOEXEC));
    if (data < 0 || misc < 0) return false;
    struct stat data_st {}, misc_st {};
    if (fstat(data.get(), &data_st) || fstat(misc.get(), &misc_st) ||
        data_st.st_dev != misc_st.st_dev) {
        return false;
    }

    struct fscrypt_get_policy_ex_arg policy {};
    policy.policy_size = sizeof(policy.policy);
    if (ioctl(misc.get(), FS_IOC_GET_ENCRYPTION_POLICY_EX, &policy) ||
        policy.policy.version != FSCRYPT_POLICY_V2 ||
        std::memcmp(policy.policy.v2.master_key_identifier, de_key_raw_ref.data(),
                    FSCRYPT_KEY_IDENTIFIER_SIZE)) {
        return false;
    }

    struct fscrypt_get_key_status_arg status {};
    status.key_spec.type = FSCRYPT_KEY_SPEC_TYPE_IDENTIFIER;
    std::memcpy(status.key_spec.u.identifier, de_key_raw_ref.data(), FSCRYPT_KEY_IDENTIFIER_SIZE);
    return ioctl(data.get(), FS_IOC_GET_ENCRYPTION_KEY_STATUS, &status) == 0 &&
           status.status == FSCRYPT_KEY_STATUS_PRESENT;
}

}  // namespace

extern "C" bool __wrap__Z34fscrypt_initialize_systemwide_keysv() {
    if (android::base::GetProperty("ro.product.device", "") != "PD2196") {
        LOG(ERROR) << "PD2196: refusing device-specific compatibility on another product";
        return false;
    }
    // Refuse the upstream missing-key generation path; preserve the installed Android data.
    if (!existingKey("/data/unencrypted/key")) return false;
    de_key_raw_ref.clear();
    if (__real__Z34fscrypt_initialize_systemwide_keysv()) {
        return existingKey("/data/misc/vold/user_keys/de/0");
    }

    // Only continue when the existing system DE key is currently installed and verified.
    // The initializer assigns de_key_raw_ref after installation, before writing the ref file.
    if (!systemDePresent() || !existingKey("/data/misc/vold/user_keys/de/0")) {
        LOG(ERROR) << "PD2196: system DE validation failed; keeping decryption failure";
        return false;
    }
    LOG(INFO) << "PD2196: verified installed system DE key; skipping recovery per-boot key";
    return true;
}
