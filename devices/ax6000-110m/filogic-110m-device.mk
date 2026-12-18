
define Build/ax6000-add-ubootmod-alias
  sh $(TOPDIR)/scripts/add-ax6000-ubootmod-alias.sh $@
endef

define Device/xiaomi_redmi-router-ax6000-110m
  DEVICE_VENDOR := Xiaomi
  DEVICE_MODEL := Redmi Router AX6000
  DEVICE_VARIANT := (110m layout)
  DEVICE_DTS := mt7986a-xiaomi-redmi-router-ax6000-110m
  DEVICE_DTS_DIR := ../dts
  DEVICE_PACKAGES := kmod-leds-ws2812b kmod-mt7915e kmod-mt7986-firmware mt7986-wo-firmware
  UBINIZE_OPTS := -E 5
  BLOCKSIZE := 128k
  PAGESIZE := 2048
  SUPPORTED_DEVICES += xiaomi,redmi-router-ax6000-ubootmod
ifeq ($(IB),)
ifneq ($(CONFIG_TARGET_ROOTFS_INITRAMFS),)
  ARTIFACTS := initramfs-factory.ubi
  ARTIFACT/initramfs-factory.ubi := append-image-stage initramfs-kernel.bin | ubinize-kernel
endif
endif
  IMAGE/sysupgrade.bin := sysupgrade-tar | ax6000-add-ubootmod-alias | append-metadata
endef
TARGET_DEVICES += xiaomi_redmi-router-ax6000-110m
