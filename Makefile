ARCHS = arm64
TARGET = iphone:clang:latest:14.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = RagnarokDiagnostics

RagnarokDiagnostics_FILES = \
    Diagnostics/Logger.mm \
    Diagnostics/NetworkCheck.mm \
    Diagnostics/Entry.mm

RagnarokDiagnostics_CFLAGS = -fobjc-arc
RagnarokDiagnostics_CCFLAGS = -std=c++17
RagnarokDiagnostics_FRAMEWORKS = Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
