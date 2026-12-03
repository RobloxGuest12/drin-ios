# DRin — Durian Package Manager
# iOS port: rootless jailbreak package targeting jailbroken iOS 15+

THEOS_PACKAGE_SCHEME = rootless
export THEOS_PACKAGE_SCHEME

INSTALL_TARGET_PROCESSES = SpringBoard

TWEAK_NAME = Drin

export ARCHS = arm64 arm64e
export TARGET = iphone:clang:15.6:15.0

include $(THEOS)/makefiles/common.mk

SUBPROJECTS = tweak

include $(THEOS_MAKE_PATH)/aggregate.mk
