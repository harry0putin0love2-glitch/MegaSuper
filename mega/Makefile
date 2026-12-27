NAME = Megasynth
DPF = $(abspath ../dpf)
DPF_PATH = $(DPF)
DPF_BUILD_DIR = build/obj-$(T)
DPF_TARGET_DIR = build/bin-$(T)
FILES_DSP = plugin/MegaPlugin.cpp
FILES_UI = plugin/MegaUI.cpp plugin/KeyCatch.cpp
UI_TYPE = opengl
include $(DPF)/Makefile.plugins.mk
BUILD_CXX_FLAGS += -std=gnu++17 -Iplugin -Idsp -O3 $(ARCHFLAGS) -fno-finite-math-only
TARGETS ?= vst3
all: $(TARGETS)
