NAME = SoulThief
DPF = $(abspath ../dpf)
DPF_PATH = $(DPF)
DPF_BUILD_DIR = build/obj-$(T)
DPF_TARGET_DIR = build/bin-$(T)
FILES_DSP = plugin/SoulPlugin.cpp plugin/gen/Voices.S
FILES_UI = plugin/SoulUI.cpp
UI_TYPE = opengl
USE_FILE_BROWSER = true
include $(DPF)/Makefile.plugins.mk
BUILD_CXX_FLAGS += -std=gnu++17 -Iplugin -Idsp -O3 $(ARCHFLAGS) -fno-finite-math-only
ifeq ($(T),win)
LINK_FLAGS += -lole32 -luuid -lshell32
endif
TARGETS ?= vst3
all: $(TARGETS)
