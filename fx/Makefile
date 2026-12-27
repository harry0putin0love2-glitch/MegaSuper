NAME = $(FX)
DPF = $(abspath ../dpf)
DPF_PATH = $(DPF)
DPF_BUILD_DIR = build/obj-$(T)/$(FX)
DPF_TARGET_DIR = build/bin-$(T)
FILES_DSP = plugin/FxPlugin.cpp
FILES_UI = plugin/FxUI.cpp
UI_TYPE = opengl
include $(DPF)/Makefile.plugins.mk
BUILD_CXX_FLAGS += -std=gnu++17 -Igen/$(FX) -Iplugin -O3 $(ARCHFLAGS) -fno-finite-math-only
TARGETS ?= vst3
all: $(TARGETS)
