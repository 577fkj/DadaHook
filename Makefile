ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME=rootless
INSTALL_TARGET_PROCESSES = DadaStaff

ifeq ($(THEOS_PACKAGE_SCHEME),rootless)
THEOS_PACKAGE_DIR = rootless
else ifeq ($(THEOS_PACKAGE_SCHEME),roothide)
THEOS_PACKAGE_DIR = roothide
else
THEOS_PACKAGE_DIR = rootful
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = jdhook

# Debian package name must be lowercase; override to a compliant name
PACKAGE_NAME = jdhook

jdhook_FILES = Tweak.xm
jdhook_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
