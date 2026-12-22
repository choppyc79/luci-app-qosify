# Before any include: after one, the last MAKEFILE_LIST entry is not this file.
THIS_DIR:=$(dir $(abspath $(lastword $(MAKEFILE_LIST))))
include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-qosify
PKG_VERSION:=$(shell sed -n 's/^VERSION="\(.*\)"/\1/p' $(THIS_DIR)qosify-luci.sh)
PKG_RELEASE:=1

PKG_MAINTAINER:=Ash Clarke <clarkeaj@hotmail.co.uk>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk

define Package/luci-app-qosify
  SECTION:=luci
  CATEGORY:=LuCI
  SUBMENU:=3. Applications
  TITLE:=LuCI interface for qosify
  DEPENDS:=+qosify +luci-base +rpcd-mod-ucode +ucode-mod-fs +ucode-mod-uci
  PKGARCH:=all
endef

define Package/luci-app-qosify/description
  Web UI for the qosify CAKE/eBPF traffic shaping daemon.
  Config files are owned by the qosify package.
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	$(CP) ./qosify-luci.sh ./LICENSE $(PKG_BUILD_DIR)/
endef

define Build/Configure
endef

# Extract the embedded app files by sourcing the installer with
# its target directories redirected into a staging root.
define Build/Compile
	( set -e; cd $(PKG_BUILD_DIR); \
		rm -rf $(PKG_BUILD_DIR)/root; \
		. ./qosify-luci.sh >/dev/null; \
		MENU_DIR=$(PKG_BUILD_DIR)/root/usr/share/luci/menu.d; \
		ACL_DIR=$(PKG_BUILD_DIR)/root/usr/share/rpcd/acl.d; \
		RPC_DIR=$(PKG_BUILD_DIR)/root/usr/share/rpcd/ucode; \
		VIEW_DIR=$(PKG_BUILD_DIR)/root/www/luci-static/resources/view/qosify; \
		STATUS_DIR=$(PKG_BUILD_DIR)/root/www/luci-static/resources/view/status/include; \
		TPL_DIR=$(PKG_BUILD_DIR)/root/usr/share/qosify-luci; \
		install_templates >/dev/null; \
		install_menu >/dev/null; \
		install_acl >/dev/null; \
		install_rpc >/dev/null; \
		install_zip >/dev/null; \
		install_view >/dev/null; \
		install_status >/dev/null )
endef

# The keep.d file is for the user's rules files: qosify's own conffiles only
# cover 00-defaults.conf.
define Package/luci-app-qosify/install
	$(INSTALL_DIR) $(1)/usr/share/luci/menu.d $(1)/usr/share/rpcd/acl.d \
		$(1)/usr/share/rpcd/ucode \
		$(1)/usr/share/qosify-luci $(1)/www/luci-static/resources/view/qosify \
		$(1)/www/luci-static/resources/view/status/include \
		$(1)/lib/upgrade/keep.d
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/usr/share/luci/menu.d/luci-app-qosify.json $(1)/usr/share/luci/menu.d/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/usr/share/rpcd/acl.d/luci-app-qosify.json $(1)/usr/share/rpcd/acl.d/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/usr/share/rpcd/ucode/qosify-files $(1)/usr/share/rpcd/ucode/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/usr/share/qosify-luci/qosify $(1)/usr/share/qosify-luci/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/usr/share/qosify-luci/00-defaults.conf $(1)/usr/share/qosify-luci/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/root/usr/share/qosify-luci/cleanup $(1)/usr/share/qosify-luci/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/www/luci-static/resources/view/qosify/main.js $(1)/www/luci-static/resources/view/qosify/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/www/luci-static/resources/view/qosify/zip.js $(1)/www/luci-static/resources/view/qosify/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/www/luci-static/resources/view/qosify/qosify.css $(1)/www/luci-static/resources/view/qosify/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/root/www/luci-static/resources/view/status/include/75_qosify.js $(1)/www/luci-static/resources/view/status/include/
	echo /etc/qosify > $(1)/lib/upgrade/keep.d/luci-app-qosify
endef

define Package/luci-app-qosify/postinst
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] || {
	rm -f /tmp/luci-indexcache.*
	rm -rf /tmp/luci-modulecache/
	/etc/init.d/rpcd reload 2>/dev/null
}
exit 0
endef

# qosify leaves clsact and ifb-dns behind when it stops, and its own prerm may
# run after this one, so a copy of cleanup waits in the background for qosify to
# exit. If qosify stays installed and running it touches nothing. The copy is a
# mktemp file: a fixed /tmp name could be created first by another user and
# rewritten before root runs it. It is made in the foreground, before the source
# is removed; the subshell holds none of apk's pipes, or apk would wait for it.
define Package/luci-app-qosify/prerm
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] || [ "$${PKG_UPGRADE}" = 1 ] || {
	t=$$(mktemp /tmp/qosify-luci-cleanup.XXXXXX) && {
		cat /usr/share/qosify-luci/cleanup > "$$t" && chmod 700 "$$t"
		( "$$t" wait; rm -f "$$t" ) </dev/null >/dev/null 2>&1 &
	}
}
exit 0
endef

define Package/luci-app-qosify/postrm
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] || {
	rm -f /tmp/luci-indexcache.*
	rm -rf /tmp/luci-modulecache/
	/etc/init.d/rpcd reload 2>/dev/null
}
exit 0
endef

$(eval $(call BuildPackage,luci-app-qosify))
