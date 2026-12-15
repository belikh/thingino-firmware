################################################################################
#
# iw
#
################################################################################

IW_VERSION = 6.11
IW_SITE = $(BR2_KERNEL_MIRROR)/software/network/iw
IW_SOURCE = iw-$(IW_VERSION).tar.xz
IW_LICENSE = GPL-2.0
IW_LICENSE_FILES = COPYING
IW_DEPENDENCIES = libnl

define IW_BUILD_CMDS
	$(MAKE) CC="$(TARGET_CC)" \
		PKG_CONFIG="$(PKG_CONFIG_HOST_BINARY)" \
		NL1FOUND=y \
		NL2FOUND=y \
		NL3FOUND=y \
		NLGENLFOUND=y \
		-C $(@D)
endef

define IW_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/iw $(TARGET_DIR)/sbin/iw
endef

$(eval $(generic-package))