#!/bin/bash
function git_sparse_clone() {
branch="$1" rurl="$2" localdir="$3" && shift 3
git clone -b $branch --depth 1 --filter=blob:none --sparse $rurl $localdir
cd $localdir
git sparse-checkout init --cone
git sparse-checkout set $@
mv -n $@ ../
cd ..
rm -rf $localdir
}

function mvdir() {
mv -n `find $1/* -maxdepth 0 -type d` ./
rm -rf $1
}

git clone --depth 1 https://github.com/Openwrt-Passwall/openwrt-passwall && mv -n openwrt-passwall/luci-app-passwall ./; rm -rf openwrt-passwall
#sed -i 's/PassWall/通行证/g' luci-app-passwall/po/zh-cn/passwall.po
sed -i "s/option start_delay '60'/option start_delay '5'/g" luci-app-passwall/root/usr/share/passwall/0_default_config
git clone --depth 1 https://github.com/Openwrt-Passwall/openwrt-passwall2 && mv -n openwrt-passwall2/luci-app-passwall2 ./; rm -rf openwrt-passwall2
#sed -i 's/msgid "PassWall 2"/msgid "通行证2"/g' luci-app-passwall2/po/zh-cn/passwall2.po
git clone --depth 1 https://github.com/Openwrt-Passwall/openwrt-passwall-packages && mvdir openwrt-passwall-packages
git clone --depth 1 https://github.com/fw876/helloworld && mv -n helloworld/{luci-app-ssr-plus,dns2socks-rust,dns2tcp,gn,lua-neturl,redsocks2} ./; rm -rf helloworld
git clone --depth 1 https://github.com/tty228/luci-app-wechatpush
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here.*#'));#g" luci-app-wechatpush/htdocs/luci-static/resources/view/wechatpush/config.js
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here:##g" luci-app-wechatpush/po/zh_Hans/wechatpush.po
sed -i "s#<br /><br />如果你在使用中遇到问题，请到这里提交：##g" luci-app-wechatpush/po/zh_Hans/wechatpush.po
sed -i 's/ OpenWrt 上/设备上/g' luci-app-wechatpush/po/zh_Hans/wechatpush.po
#git clone -b openwrt-18.06 --depth 1 https://github.com/tty228/luci-app-wechatpush luci-app-serverchan
git clone --depth 1 https://github.com/YunHair/luci-app-wechatpush-pro
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here.*#'));#g" luci-app-wechatpush-pro/htdocs/luci-static/resources/view/wechatpush-pro/config.js
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here:##g" luci-app-wechatpush-pro/po/zh_Hans/wechatpush-pro.po
sed -i "s#<br /><br />如果你在使用中遇到问题，请到这里提交：##g" luci-app-wechatpush-pro/po/zh_Hans/wechatpush-pro.po
sed -i 's/ OpenWrt 上/设备上/g' luci-app-wechatpush-pro/po/zh_Hans/wechatpush-pro.po
sed -i 's/微信推送-pro/微信推送Pro/g' luci-app-wechatpush-pro/po/zh_Hans/wechatpush-pro.po
git clone --depth 1 https://github.com/zzsj0928/luci-app-pushbot
#git clone --depth 1 https://github.com/gaoyaxuan/luci-app-pushbot
git clone --depth 1 https://github.com/sbwml/luci-app-airconnect airconnect1 && mv -n airconnect1/*airconnect ./; rm -rf airconnect1
#git clone --depth 1 https://github.com/CC13594759/luci-app-airconnect airconnect1 && mv -n airconnect1/*airconnect ./; rm -rf airconnect1 lua版本
#git clone --depth 1 https://github.com/sbwml/luci-app-alist alist1 && mv -n alist1/*alist ./; rm -rf alist1
git clone --depth 1 https://github.com/sbwml/luci-app-openlist2 openlist1 && mv -n openlist1/*openlist2 ./; rm -rf openlist1
#git clone --depth 1 https://github.com/lmq8267/luci-app-alist alist1 && mv -n alist1/*alist ./; rm -rf alist1
#git clone --depth 1 https://github.com/sbwml/luci-app-filemanager
#git clone --depth 1 https://github.com/QiuSimons/openwrt-mos && mv -n openwrt-mos/luci-app-mosdns ./ ; rm -rf openwrt-mos
git clone --depth 1 https://github.com/sbwml/luci-app-mentohust mentohust1 && mv -n mentohust1/*mentohust ./; rm -rf mentohust1
git clone --depth 1 https://github.com/sbwml/luci-app-mosdns openwrt-mos && mv -n openwrt-mos/{*mosdns,geo2txt} ./; rm -rf openwrt-mos
git clone --depth 1 https://github.com/sbwml/luci-app-qbittorrent qbittorrent1 && mv -n qbittorrent1/{*qbittorrent,qt*,rb*} ./; rm -rf qbittorrent1
git clone --depth 1 https://github.com/teleostnacl/luci-app-qbittorrent-static qbittorrent-static1 && mv -n qbittorrent-static1/*qbittorrent* ./; rm -rf qbittorrent-static1
git clone --depth 1 https://github.com/sbwml/luci-app-quickfile quickfile1 && mv -n quickfile1/*quickfile ./; rm -rf quickfile1
git clone --depth 1 https://github.com/sbwml/luci-app-ramfree
git clone --depth 1 https://github.com/sbwml/luci-app-smbuser
sed -i "s#Samba4 用户管理#SMB用户管理#g" luci-app-smbuser/po/zh-cn/smbuser.po
git clone --depth 1 https://github.com/sbwml/luci-app-webdav
git clone -b 27.x --depth 1 https://github.com/sbwml/packages_lang_golang golang
#sed -i "s#GO_VERSION_PATCH:=6#GO_VERSION_PATCH:=7#g" golang/golang/Makefile
#sed -i "s#58cbf771e44d76de6f56d19e33b77d745a1e489340922875e46585b975c2b059#178f2832820274b43e177d32f06a3ebb0129e427dd20a5e4c88df2c1763cf10a#g" golang/golang/Makefile
#!git clone --depth 1 https://github.com/sbwml/packages_utils_containerd containerd
#!git clone --depth 1 https://github.com/sbwml/packages_utils_docker docker
#!git clone --depth 1 https://github.com/sbwml/packages_utils_dockerd dockerd
#!git clone --depth 1 https://github.com/sbwml/packages_utils_runc runc
git clone --depth 1 https://github.com/sbwml/openwrt_pkgs sbwmlpack && mv -n sbwmlpack/{luci-app-socat,luci-app-ota,otahelper} ./; rm -rf sbwmlpack
sed -i 's/services/network/g' luci-app-socat/root/usr/share/luci/menu.d/luci-app-socat.json
#lua版本
#git clone --depth 1 https://github.com/chenmozhijin/luci-app-socat socat1 && mv -n socat1/luci-app-socat ./; rm -rf socat1
#git clone --depth 1 https://github.com/mylucien/luci-app-socat
#需配合target/linux/bcm27xx/base-files/lib/upgrade/ota.sh
#git clone --depth 1 https://github.com/istoreos/istoreos istoreos && mv -n istoreos/package/diy/luci-app-ota ./; rm -rf istoreos
git clone --depth 1 https://github.com/immortalwrt/homeproxy luci-app-homeproxy
#sed -i "s#HomeProxy#家庭代理#g" luci-app-homeproxy/root/usr/share/luci/menu.d/luci-app-homeproxy.json
git clone --depth 1 https://github.com/vernesong/OpenClash && mv -n OpenClash/luci-app-openclash ./; rm -rf OpenClash
#sed -i 's/msgstr "OpenClash"/msgstr "OpenClash"/g' luci-app-openclash/po/zh-cn/openclash.zh-cn.po
git clone --depth 1 https://github.com/destan19/OpenAppFilter && mvdir OpenAppFilter
#sed -i '52,54d' luci-app-oaf/luasrc/model/cbi/appfilter/feature.lua
git clone --depth 1 https://github.com/lisaac/luci-app-diskman diskman && mv -n diskman/applications/luci-app-diskman ./; rm -rf diskman
git clone --depth 1 https://github.com/lisaac/luci-app-dockerman dockerman && mv -n dockerman/applications/luci-app-dockerman ./; rm -rf dockerman
sed -i 's/40)/45)/g' luci-app-dockerman/luasrc/controller/dockerman.lua
sed -i '21,22d' luci-app-dockerman/luasrc/model/cbi/dockerman/overview.lua
#sed -i '/auto_start/d' luci-app-dockerman/root/etc/uci-defaults/luci-app-dockerman
#sbwml for nft
#git clone -b openwrt-24.10 --depth 1 https://github.com/sbwml/luci-app-dockerman
##git clone --depth 1 https://github.com/gitbruc/luci-app-dockerman
#!git clone --depth 1 https://github.com/sirpdboy/luci-app-dockerman dockerman1 && mv -n dockerman1/luci-app-dockerman ./; rm -rf dockerman1
#git clone --depth 1 https://github.com/lisaac/luci-lib-docker libdocker && mv -n libdocker/collections/luci-lib-docker ./; rm -rf libdocker
##git clone --depth 1 https://github.com/sbwml/luci-theme-argon argon1 && mv -n argon1/luci-theme-argon ./; rm -rf argon1
##sed -i '23d' luci-theme-argon/luasrc/view/themes/argon/footer.htm
##sed -i '23d' luci-theme-argon/luasrc/view/themes/argon/footer_login.htm
#Jerry版本
#git clone -b v2.4.3 --depth 1 https://github.com/jerrykuku/luci-theme-argon
#sed -i '23,30d' luci-theme-argon/luasrc/view/themes/argon/footer.htm
#sed -i '24,25d' luci-theme-argon/luasrc/view/themes/argon/footer_login.htm
git clone -b v2.4.8 --depth 1 https://github.com/jerrykuku/luci-theme-argon
sed -i '22,29d' luci-theme-argon/ucode/template/themes/argon/footer.ut
sed -i "s#{{ version.disturl }}##g" luci-theme-argon/ucode/template/themes/argon/footer.ut
sed -i "s#{{ version.distname }} {{ version.distversion }}-{{ version.distrevision }}#R{{ version.distversion }}#g" luci-theme-argon/ucode/template/themes/argon/footer.ut
#!sed -i "s#{{ version.distname }} {{ version.distversion }}-{{ version.distrevision }}#R8.3.19.0410#g" luci-theme-argon/ucode/template/themes/argon/footer.ut
sed -i '23,24d' luci-theme-argon/ucode/template/themes/argon/footer_login.ut
sed -i "s#{{ version.disturl }}##g" luci-theme-argon/ucode/template/themes/argon/footer_login.ut
sed -i "s#{{ version.distname }} {{ version.distversion }}-{{ version.distrevision }}#R{{ version.distversion }}#g" luci-theme-argon/ucode/template/themes/argon/footer_login.ut
#!sed -i "s#{{ version.distname }} {{ version.distversion }}-{{ version.distrevision }}#R8.3.19.0410#g" luci-theme-argon/ucode/template/themes/argon/footer_login.ut
#Jerry版本
git clone --depth 1 https://github.com/jerrykuku/luci-app-argon-config
git clone --depth 1 https://github.com/eamonxg/luci-theme-aurora
git clone --depth 1 https://github.com/eamonxg/luci-app-aurora-config
#git clone --depth 1 https://github.com/Beomjun/luci-theme-smart
git_sparse_clone master "https://github.com/x-wrt/com.x-wrt" "x-wrt" luci-app-fakemesh luci-app-wizard
#git clone --depth 1 https://github.com/yufanpin/luci-app-wizard
#git clone --depth 1 https://github.com/kiddin9/luci-app-wizard
#git_sparse_clone main "https://github.com/kiddin9/kwrt-packages" "kwrt-packages" luci-app-bypass
git clone --depth 1 https://github.com/kiddin9/luci-app-dnsfilter
#sed -i 's/ipset/dnsmasq_full_ipset/g' luci-app-dnsfilter/Makefile
git clone --depth 1 https://github.com/kiddin9/luci-app-timewol
#lua版本
#git clone --depth 1 https://github.com/animegasan/luci-app-wolplus
#Js版本
git clone --depth 1 https://github.com/sakura-builder1/luci-app-wolplus
git clone --depth 1 https://github.com/isalikai/luci-app-owq-wol
#git clone --depth 1 https://github.com/smartdns/openwrt-smartdns smartdns
git clone --depth 1 https://github.com/smartdns/luci-app-smartdns
#sed -i '1690,1713d' luci-app-smartdns/htdocs/luci-static/resources/view/smartdns/smartdns.js
#git clone --depth 1 https://github.com/yichya/luci-app-xray
#git clone --depth 1 https://github.com/liudf0716/luci-app-xfrpc
git clone -b dev --depth 1 https://github.com/justice2001/luci-app-multi-frpc
#git clone --depth 1 https://github.com/GWan1234/luci-app-caddy-JS caddy2 && mv -n caddy2/luci-app-caddy ./; rm -rf caddy2
git clone --depth 1 https://github.com/lmq8267/luci-app-caddy caddy1 && mv -n caddy1/luci-app-caddy ./; rm -rf caddy1
sed -i 's/\(Web 服务器")\).*/\1)/' luci-app-caddy/luasrc/model/cbi/caddy/caddy.lua
git clone --depth 1 https://github.com/lmq8267/luci-app-cloudflared cloudflared1 && mv -n cloudflared1/luci-app-cloudflared ./; rm -rf cloudflared1
#git clone --depth 1 https://github.com/lmq8267/luci-app-easytier easytier1 && mv -n easytier1/*easytier ./; rm -rf easytier1
git clone --depth 1 https://github.com/EasyTier/luci-app-easytier easytier1 && mv -n easytier1/*easytier ./; rm -rf easytier1
sed -i 's#Tokio framework. "#Tokio framework. ")#g' luci-app-easytier/luasrc/model/cbi/easytier_status.lua
sed -i '5,10d' luci-app-easytier/luasrc/model/cbi/easytier_status.lua
sed -i '679,692d' luci-app-easytier/luasrc/view/easytier/easytier_cli.htm
git clone --depth 1 https://github.com/lmq8267/luci-app-vnt vnt1 && mv -n vnt1/*vnt* ./; rm -rf vnt1
sed -i '5d' luci-app-vnt/luasrc/model/cbi/vnt.lua
sed -i 's/util/xml/g' luci-app-vnt/luasrc/model/cbi/vnt.lua
sed -i 's/github.moeyy.xyz/gh-proxy.com/g' luci-app-vnt/root/etc/init.d/vnt
sed -i 's/gh.llkk.cc/github.akams.cn/g' luci-app-vnt/root/etc/init.d/vnt
sed -i 's/config_get_bool web_wan "\$web_wan"/config_get_bool web_wan "\$cfg"/' luci-app-vnt/root/etc/init.d/vnt
sed -i '/uci set firewall.vntsweb.enabled="1"/a\		else\n		   uci -q delete firewall.vntsweb' luci-app-vnt/root/etc/init.d/vnt
git clone --depth 1 https://github.com/ycscg-org/luci-app-vnt1
sed -i '47d' luci-app-vnt1/luasrc/model/cbi/vnt1.lua
sed -i 's/util/xml/g' luci-app-vnt1/luasrc/model/cbi/vnt1.lua
#sed -i 's/github.moeyy.xyz/gh-proxy.com/g' luci-app-vnt1/root/etc/init.d/vnt1
#sed -i 's/gh.llkk.cc/github.akams.cn/g' luci-app-vnt1/root/etc/init.d/vnt1
sed -i 's/config_get_bool web_wan "\$web_wan"/config_get_bool web_wan "\$cfg"/' luci-app-vnt1/root/etc/init.d/vnt1
sed -i '/uci set firewall.vntsweb.enabled="1"/a\		else\n		   uci -q delete firewall.vntsweb' luci-app-vnt1/root/etc/init.d/vnt1
git clone --depth 1 https://github.com/whzhni1/luci-app-vnt2 vnt2 && mv -n vnt2/*vnt* ./; rm -rf vnt2
#git clone --depth 1 https://github.com/weicaixian86/luci-app-vnt2 vnt2 && mv -n vnt2/*vnt2 ./; rm -rf vnt2
git clone --depth 1 https://github.com/weicaixian86/luci-app-vnt2cli vnt2cli && mv -n vnt2cli/*vnt2cli ./; rm -rf vnt2cli
#git clone --depth 1 https://github.com/wanghlstar/luci-app-vnt2web vnt2web && mv -n vnt2web/*vnt2web ./; rm -rf vnt2web
git clone --depth 1 https://github.com/virkingz/luci-app-vnt2web vnt2web && mv -n vnt2web/*vnt2web ./; rm -rf vnt2web
git clone --depth 1 https://github.com/ycscg-org/luci-app-vnt2-web
git clone --depth 1 https://github.com/sirpdboy/luci-app-taskplan taskplan1 && mv -n taskplan1/luci-app-taskplan ./; rm -rf taskplan1
#git clone --depth 1 https://github.com/sirpdboy/luci-app-timecontrol timecontrol1 && mv -n timecontrol1/luci-app-timecontrol ./; rm -rf timecontrol1
#sed -i 's#..translate("Suggested feedback:.*##g' luci-app-timecontrol/luasrc/model/cbi/timecontrol.lua
git clone --depth 1 https://github.com/gaobin89/luci-app-timecontrol timecontrol2 && mv -n timecontrol2/luci-app-timecontrol ./; rm -rf timecontrol2
sed -i "s#IPv4/IPv6') + '<br/>' +#IPv4/IPv6'));#g" luci-app-timecontrol/htdocs/luci-static/resources/view/timecontrol/rules.js
#sed -i "229,230d" luci-app-timecontrol/htdocs/luci-static/resources/view/timecontrol/rules.js
sed -i "552d" luci-app-timecontrol/htdocs/luci-static/resources/view/timecontrol/rules.js
git clone --depth 1 https://github.com/sirpdboy/luci-app-adguardhome adguardhome1 && mv -n adguardhome1/luci-app-adguardhome ./; rm -rf adguardhome1
#git clone --depth 1 https://github.com/rule2c/luci-app-timecontrol timecontrol3 && mv -n timecontrol3/luci-app-timecontrol ./; rm -rf timecontrol3
#git clone --depth 1 https://github.com/rufengsuixing/luci-app-adguardhome adguardhome1 && mv -n adguardhome1/luci-app-adguardhome ./; rm -rf adguardhome1
#git clone --depth 1 https://github.com/kenzok78/luci-app-adguardhome adguardhome1 && mv -n adguardhome1/luci-app-adguardhome ./; rm -rf adguardhome1
#git clone --depth 1 https://github.com/xiaoxiao29/luci-app-adguardhome adguardhome2 && mv -n adguardhome2/{AdGuardHome,luci-app-adguardhome} ./; rm -rf adguardhome2
#git clone --depth 1 https://github.com/w9315273/luci-app-adguardhome
git clone --depth 1 https://github.com/Ozero-top/luci-app-adguardhome-lite adguardhome3 && mv -n adguardhome3/src/*adguardhome* ./; rm -rf adguardhome3
sed -i 's#translate("AdGuard Home Admin Center")#"AGH管理中心"#g' luci-app-adguardhome-lite/luasrc/controller/adguardhome_lite.lua
sed -i 's#"AdGuard Home 管理中心"#"AGH管理中心"#g' luci-app-adguardhome-lite/po/zh-cn/luci-app-adguardhome-lite.po
#sed -i 's#"AdGuard Home 管理中心"#"AGH管理中心"#g' luci-app-adguardhome-lite/po/zh_Hans/luci-app-adguardhome-lite.po
sed -i '/项目/d' luci-app-adguardhome-lite/luasrc/view/adguardhome_lite/panel/footer.htm
git clone --depth 1 https://github.com/sirpdboy/luci-app-advanced
git clone --depth 1 https://github.com/sirpdboy/luci-app-advancedplus
git clone --depth 1 https://github.com/sirpdboy/luci-app-chatgpt-web
git clone --depth 1 https://github.com/sirpdboy/luci-app-cupsd cupsd1 && mv -n cupsd1/*cups* ./; rm -rf cupsd1
git clone --depth 1 https://github.com/sirpdboy/luci-app-ddns-go ddns-go1 && mv -n ddns-go1/*ddns-go ./; rm -rf ddns-go1
rm -rf luci-app-ddns-go/root/etc/config
#sed -i "s#statusView,#statusView);#g" luci-app-ddns-go/htdocs/luci-static/resources/view/ddns-go/config.js
#sed -i '283,292d' luci-app-ddns-go/htdocs/luci-static/resources/view/ddns-go/config.js
#sed -i '222,231d' luci-app-ddns-go/htdocs/luci-static/resources/view/ddns-go/log.js
git clone --depth 1 https://github.com/sirpdboy/luci-app-eqosplus
sed -i 's#..translate("Suggested feedback:.*##g' luci-app-eqosplus/luasrc/model/cbi/eqosplus.lua
git clone --depth 1 https://github.com/sirpdboy/luci-app-netdata netdata1 && mv -n netdata1/luci-app-netdata ./; rm -rf netdata1
git clone --depth 1 https://github.com/huchd0/luci-app-netwiz netwiz1 && mv -n netwiz1/luci-app-netwiz ./; rm -rf netwiz1
chmod +x luci-app-netwiz/root/usr/libexec/rpcd/netwiz
chmod +x luci-app-netwiz/root/usr/libexec/rpcd/netwiz_dev
chmod +x luci-app-netwiz/root/usr/libexec/netwiz-autodetect.sh
chmod +x luci-app-netwiz/root/usr/libexec/netwiz-monitor-loop.sh
chmod +x luci-app-netwiz/root/etc/init.d/netwiz-monitor
chmod +x luci-app-netwiz/root/etc/init.d/netwiz-recovery
chmod +x luci-app-netwiz/root/etc/init.d/netwiz-watchdog
chmod +x luci-app-netwiz/root/etc/hotplug.d/dhcp/99-netwiz-guard
sed -i "s#Netwiz 网络设置向导#网络设置向导#g" luci-app-netwiz/po/zh_Hans/netwiz.po
#sed -i "s#网络向导#路由向导#g" luci-app-netwiz/po/zh_Hans/netwiz.po
git clone --depth 1 https://github.com/sirpdboy/luci-app-netwizard netwizard1 && mv -n netwizard1/luci-app-netwizard ./; rm -rf netwizard1
#sed -i 's#..translate("For specific usage,.*# )#g' luci-app-netwizard/luasrc/model/cbi/netwizard/netwizard.lua
git clone --depth 1 https://github.com/sirpdboy/netspeedtest netspeedtest1 && mv -n netspeedtest1/{*speedtest*,homebox} ./; rm -rf netspeedtest1
#git clone --depth 1 https://github.com/muink/luci-app-netspeedtest
#git clone --depth 1 https://github.com/gdy666/luci-app-lucky lucky1 && mv -n lucky1/*lucky ./; rm -rf lucky1
#git clone --depth 1 https://github.com/0x5826/luci-app-lucky lucky1 && mv -n lucky1/*lucky ./; rm -rf lucky1
##git clone --depth 1 https://github.com/sirpdboy/luci-app-lucky lucky1 && mv -n lucky1/*lucky ./; rm -rf lucky1
##sed -i '143,152d' luci-app-lucky/htdocs/luci-static/resources/view/lucky/config.js
git clone --depth 1 https://github.com/whzhni1/luci-app-lucky lucky1 && mv -n lucky1/luci-app-lucky ./; rm -rf lucky1
#git clone --depth 1 https://github.com/sirpdboy/luci-app-parentcontrol
git clone --depth 1 https://github.com/neohob/luci-app-parentcontrol
git clone --depth 1 https://github.com/sirpdboy/luci-app-partexp partexp1 && mv -n partexp1/luci-app-partexp ./; rm -rf partexp1
#sed -i 's#<br/>For specific usage,.*# )#g' luci-app-partexp/luasrc/model/cbi/partexp/global.lua
git clone --depth 1 https://github.com/sirpdboy/luci-app-poweroffdevice poweroffdevice1 && mv -n poweroffdevice1/luci-app-poweroffdevice ./; rm -rf poweroffdevice1
git clone --depth 1 https://github.com/sirpdboy/luci-app-watchdog watchdog1 && mv -n watchdog1/*watchdog ./; rm -rf watchdog1
#替换通配
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here.*#'));#g" luci-app-watchdog/htdocs/luci-static/resources/view/watchdog/basic.js
sed -i "s#\[ statusView ,#statusView);#g" luci-app-watchdog/htdocs/luci-static/resources/view/watchdog/basic.js
#sed -i '97,107d' luci-app-watchdog/htdocs/luci-static/resources/view/watchdog/basic.js
#sed -i '96,105d' luci-app-watchdog/htdocs/luci-static/resources/view/watchdog/log.js
sed -i "s#<br /><br />If you encounter any issues while using it, please submit them here:##g" luci-app-watchdog/po/zh_Hans/watchdog.po
sed -i "s#<br /><br />如果你在使用中遇到问题，请到这里提交：##g" luci-app-watchdog/po/zh_Hans/watchdog.po
sed -i 's/openwrt的/设备的/g' luci-app-watchdog/po/zh_Hans/watchdog.po
sed -i "s/option enable '0'/option enable '1'/g" watchdog/files/watchdog.config
#sed -i "s/1,/44,/g" luci-app-watchdog/root/usr/share/luci/menu.d/luci-app-watchdog.json
#sed -i 's|"/tmp/watchdog/\*": \[ "write" \]|"/tmp/watchdog/*": [ "write" ],|g' luci-app-watchdog/root/usr/share/rpcd/acl.d/luci-app-watchdog.json
git clone --depth 1 https://github.com/sirpdboy/luci-theme-kucat
git clone --depth 1 https://github.com/sirpdboy/luci-app-kucat-config
git clone --depth 1 https://github.com/sirpdboy/luci-theme-opentopd
#git clone --depth 1 https://github.com/asvow/luci-app-tailscale
#git clone --depth 1 https://github.com/Jaykwok2999/luci-app-tailscale tailscale1 && mv -n tailscale1/*tailscale ./; rm -rf tailscale1
git clone --depth 1 https://github.com/whzhni1/luci-app-tailscale tailscale1 && mv -n tailscale1/*tailscale ./; rm -rf tailscale1
git clone --depth 1 https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community tailscale2 && mv -n tailscale2/*tailscale* ./; rm -rf tailscale2
git clone --depth 1 https://github.com/permails/luci-app-headscale
git clone --depth 1 https://github.com/permails/openwrt-headscale headscale
git clone --depth 1 https://github.com/Thaolga/openwrt-nekobox && mv -n openwrt-nekobox/luci-app-nekobox ./; rm -rf openwrt-nekobox
#git clone --depth 1 https://github.com/fcshark-org/openwrt-fchomo mihomo1 && mv -n mihomo1/{mihomo,luci-app-fchomo} ./; rm -rf mihomo1
git clone --depth 1 https://github.com/nikkinikki-org/OpenWrt-nikki && mv -n OpenWrt-nikki/*nikki ./; rm -rf OpenWrt-nikki
sed -i 's/<a href="https:\/\/github\.com\/nikkinikki-org\/OpenWrt-nikki\/wiki" target="_blank">${_(\x27How To Use\x27)}<\/a>//g' luci-app-nikki/htdocs/luci-static/resources/view/nikki/app.js
git clone --depth 1 https://github.com/nikkinikki-org/OpenWrt-momo && mv -n OpenWrt-momo/*momo ./; rm -rf OpenWrt-momo
git clone --depth 1 https://github.com/laipeng668/luci-app-gecoosac gecoosac1 && mv -n gecoosac1/*gecoosac ./; rm -rf gecoosac1
git clone --depth 1 https://github.com/ophub/luci-app-amlogic amlogic1 && mv -n amlogic1/luci-app-amlogic ./; rm -rf amlogic1
git clone --depth 1 https://github.com/clion007/adss adss1 && mv -n adss1/*-adss ./; rm -rf adss1
git clone --depth 1 https://github.com/QiuSimons/openwrt-natflow natflow1 && mv -n natflow1/natflow ./; rm -rf natflow1
#git clone --depth 1 https://github.com/QiuSimons/luci-app-dae dae1 && mv -n dae1/*dae ./; rm -rf dae1
#git clone --depth 1 https://github.com/QiuSimons/luci-app-daed daed1 && mv -n daed1/*daed ./; rm -rf daed1
git clone --depth 1 https://github.com/sudo-bai/luci-app-cloud-control cloud-control1 && mv -n cloud-control1/*cloud-control ./; rm -rf cloud-control1
#!git clone --depth 1 https://github.com/EkkoG/openwrt-natmap natmap
#!git clone --depth 1 https://github.com/EkkoG/luci-app-natmap
git clone --depth 1 https://github.com/muink/openwrt-natmapt natmapt
git clone --depth 1 https://github.com/muink/luci-app-natmapt
git clone --depth 1 https://github.com/muink/openwrt-stuntman stuntman
git clone --depth 1 https://github.com/muink/openwrt-rgmac rgmac
git clone --depth 1 https://github.com/muink/luci-app-change-mac
sed -i "s#MAC 地址随机化#MAC随机化#g" luci-app-change-mac/po/zh-cn/change-mac.po
git clone --depth 1 https://github.com/newadev/luci-app-arcma arcma1 && mv -n arcma1/*arcma ./; rm -rf arcma1
#sed -i "s#自动 MAC 地址随机化#MAC随机化#g" luci-app-arcma/po/zh-Hans/arcma.po
git clone --depth 1 https://github.com/muink/luci-app-tinyfilemanager
git clone --depth 1 https://github.com/gSpotx2f/luci-app-cpu-perf
git clone --depth 1 https://github.com/gSpotx2f/luci-app-cpu-status
git clone --depth 1 https://github.com/gSpotx2f/luci-app-cpu-status-mini
git clone --depth 1 https://github.com/gSpotx2f/luci-app-disks-info
#git clone --depth 1 https://github.com/gSpotx2f/luci-app-internet-detector internet-detector1 && mv -n internet-detector1/*internet-detector* ./; rm -rf internet-detector1
#git clone --depth 1 https://github.com/waynesg/luci-app-internet-detector internet-detector1 && mv -n internet-detector1/*internet-detector* ./; rm -rf internet-detector1
git clone --depth 1 https://github.com/gSpotx2f/luci-app-interfaces-statistics
git clone --depth 1 https://github.com/gSpotx2f/luci-app-temp-status
git clone --depth 1 https://github.com/UnblockNeteaseMusic/luci-app-unblockneteasemusic
sed -i "s#<br/>' +#'));#g" luci-app-unblockneteasemusic/htdocs/luci-static/resources/view/unblockneteasemusic/config.js
sed -i '77d' luci-app-unblockneteasemusic/htdocs/luci-static/resources/view/unblockneteasemusic/config.js
sed -i "s#解除网易云音乐播放限制#网易云解锁#g" luci-app-unblockneteasemusic/root/usr/share/luci/menu.d/luci-app-unblockneteasemusic.json
git clone --depth 1 https://github.com/Mark2T/luci-app-unblockneteasemusic-gdstudio
git clone --depth 1 https://github.com/brvphoenix/wrtbwmon wrtbwmon1 && mv -n wrtbwmon1/wrtbwmon ./; rm -rf wrtbwmon1
git clone --depth 1 https://github.com/brvphoenix/luci-app-wrtbwmon openwrt-wrtbwmon1 && mv -n openwrt-wrtbwmon1/luci-app-wrtbwmon ./; rm -rf openwrt-wrtbwmon1
#git clone --depth 1 https://github.com/gitbruc/openwrt-wrtbwmon openwrt-wrtbwmon1 && mv -n openwrt-wrtbwmon1/*wrtbwmon ./; rm -rf openwrt-wrtbwmon1
git clone --depth 1 https://github.com/animegasan/luci-app-droidmodem
git clone --depth 1 https://github.com/lvqier/luci-app-dnsmasq-ipset
#git clone --depth 1 https://github.com/chenmozhijin/turboacc turboacc1 && mv -n turboacc1/luci-app-turboacc ./; rm -rf turboacc1
#git clone -b package --depth 1 https://github.com/chenmozhijin/turboacc turboacc-packages
git clone --depth 1 https://github.com/Arthur97172/luci-app-turboacc
sed -i 's/TurboACC加速/网络加速/g' luci-app-turboacc/po/zh_Hans/turboacc.po
git clone --depth 1 https://github.com/lucikap/luci-app-nettask nettask1 && mv -n nettask1/*nettask ./; rm -rf nettask1
git clone --depth 1 https://github.com/torguardvpn/luci-app-easymesh
#git clone --depth 1 https://github.com/mingxiaoyu/luci-app-cloudflarespeedtest cloudflarespeedtest1 && mv -n cloudflarespeedtest1/applications/luci-app-cloudflarespeedtest ./; rm -rf cloudflarespeedtest1
git clone --depth 1 https://github.com/stevenjoezhang/luci-app-cloudflarespeedtest
#git clone --depth 1 https://github.com/kimmax603/luci-app-cloudflarespeedtest
git clone --depth 1 https://github.com/linkease/nas-packages nas-packages1 && mv -n nas-packages1/network/services/* ./; rm -rf nas-packages1
git clone --depth 1 https://github.com/linkease/nas-packages-luci nas-packages-luci1 && mv -n nas-packages-luci1/luci/* ./; rm -rf nas-packages-luci1
git clone --depth 1 https://github.com/linkease/istore istore1 && mv -n istore1/luci/* ./; rm -rf istore1
git clone --depth 1 https://github.com/linkease/lcdsimple lcdsimple1 && mvdir lcdsimple1
git clone --depth 1 https://github.com/kiddin9/luci-app-syscontrol
git clone --depth 1 https://github.com/4IceG/luci-app-sms-tool sms-tool1 && mv -n sms-tool1/*sms-tool ./; rm -rf sms-tool1
git clone --depth 1 https://github.com/4IceG/luci-app-sms-tool-js sms-tool2 && mv -n sms-tool2/luci-app-sms-tool-js ./; rm -rf sms-tool2
git clone --depth 1 https://github.com/4IceG/luci-app-crontab-wizard crontab-wizard1 && mv -n crontab-wizard1/luci-app-crontab-wizard ./; rm -rf crontab-wizard1
git clone --depth 1 https://github.com/4IceG/luci-app-modemband modemband1 && mv -n modemband1/*modemband ./; rm -rf modemband1
git clone --depth 1 https://github.com/4IceG/luci-app-modemdata modemdata1 && mv -n modemdata1/luci-app-modemdata ./; rm -rf modemdata1
git clone --depth 1 https://github.com/timsaya/openwrt-bandix bandix1 && mv -n bandix1/*bandix ./bandix; rm -rf bandix1
git clone --depth 1 https://github.com/timsaya/luci-app-bandix bandix2 && mv -n bandix2/*bandix ./; rm -rf bandix2
#sed -i "s#Bandix 流量监控#流量监控#g" luci-app-bandix/po/zh-cn/bandix.po
#sed -i "s#Bandix DNS 监控#DNS 监控#g" luci-app-bandix/po/zh_Hans/bandix.po
#sed -i "s#Bandix 连接监控#连接监控#g" luci-app-bandix/po/zh_Hans/bandix.po
#sed -i "s#Bandix 流量监控#流量监控#g" luci-app-bandix/root/usr/share/luci/status/bandix.json
sed -i "s#Bandix#流量监控#g" luci-app-bandix/root/usr/share/luci/menu.d/luci-app-bandix.json
#添加意见反馈信息
sed -i '675,683d' luci-app-bandix/htdocs/luci-static/resources/view/bandix/settings.js
#sed -i '670,676d' luci-app-bandix/htdocs/luci-static/resources/view/bandix/settings.js
git clone --depth 1 https://github.com/timsaya/openwrt-bandix-plus bandixp1 && mv -n bandixp1/*bandix-plus ./bandix-plus; rm -rf bandixp1
git clone --depth 1 https://github.com/timsaya/luci-app-bandix-plus bandixp2 && mv -n bandixp2/*bandix-plus ./; rm -rf bandixp2
sed -i "s#Bandix#流量监控#g" luci-app-bandix-plus/root/usr/share/luci/menu.d/luci-app-bandix-plus.json
#添加意见反馈信息
sed -i '245,252d' luci-app-bandix-plus/htdocs/luci-static/resources/view/bandix_plus/settings.js
git clone --depth 1 https://github.com/qianlyun123/luci-app-modem
#git clone --depth 1 https://github.com/zzxym/luci-app-sdwan sdwan1 && mv -n sdwan1/*sdwan ./; rm -rf sdwan1
git clone --depth 1 https://github.com/iv7777/luci-app-authshield
git clone --depth 1 https://github.com/esirplayground/luci-app-poweroff
git clone --depth 1 https://github.com/animegasan/luci-app-ipinfo
git clone --depth 1 https://github.com/animegasan/luci-app-dnsleaktest
git clone --depth 1 https://github.com/alrescha79-cmd/luci-app-ipinfo-mod
git clone --depth 1 https://github.com/aurelius1688/luci-app-hardware-monitor hardware-monitor1 && mv -n hardware-monitor1/luci-app-hardware-monitor ./; rm -rf hardware-monitor1
git clone --depth 1 https://github.com/niki-no/luci-app-mydomain mydomain1 && mv -n mydomain1/luci-app-mydomain ./; rm -rf mydomain1
git clone --depth 1 https://github.com/LazuliKao/luci-app-portweaver portweaver1 && mv -n portweaver1/package/*portweaver* ./; rm -rf portweaver1
#git clone --depth 1 https://github.com/hxzlplp7/luci-app-argo
#git clone --depth 1 https://github.com/hxzlplp7/luci-app-warp
#git clone --depth 1 https://github.com/hxzlplp7/luci-app-socks-clash
git clone --depth 1 https://github.com/kuoruan/openwrt-upx upx1 && mv -n upx1/{ucl,upx} ./; rm -rf upx1
git clone --depth 1 https://github.com/davidu2003/luci-app-httping
git clone --depth 1 https://github.com/onchina/luci-app-nvr
git clone --depth 1 https://github.com/gaoderby/luci-app-kms kms1 && mv -n kms1/luci/applications/luci-app-vlmcsd kms1/package/network/vlmcsd ./; rm -rf kms1
sed -i "s#Vlmcsd KMS 服务器#KMS 服务器#g" luci-app-vlmcsd/po/zh_Hans/vlmcsd.po
#git clone --depth 1 https://github.com/de-quenx/luci-app-netmonitor netmonitor1 && mv -n netmonitor1/luci-app-netmonitor ./; rm -rf netmonitor1
git clone --depth 1 https://github.com/hzy306016819/luci-app-openvpn-admin
git clone --depth 1 https://github.com/science2468/luci-app-hev-scoks5-tunnel
git clone --depth 1 https://github.com/MayflyDestiny/luci-app-mosdns-panel mosdns-panel1 && mv -n mosdns-panel1/luci-app-mosdns-panel ./; rm -rf mosdns-panel1
git clone --depth 1 https://github.com/zouzonghao/luci-app-dufs
sed -i "s#%y%m%d-%H%M#%y%m%d.%H%M#g" luci-app-dufs/Makefile
sed -i "s#Dufs 文件服务#Dufs#g" luci-app-dufs/root/usr/share/luci/menu.d/luci-app-dufs.json
git clone --depth 1 https://github.com/findnr/findnr-feeds findnr1 && mv -n findnr1/{luci-*,cymfrp} ./; rm -rf findnr1
git clone --depth 1 https://github.com/LIKE2000-ART/luci-app-picoclaw picoclaw1 && mv -n picoclaw1/*picoclaw ./; rm -rf picoclaw1
#git clone --depth 1 https://github.com/GennKann/luci-app-picoclaw picoclaw1 && mv -n picoclaw1/*picoclaw ./; rm -rf picoclaw1
git clone --depth 1 https://github.com/10000ge10000/luci-app-openclaw
#git clone --depth 1 https://github.com/a10463981/luci-app-clawpanel
git clone --depth 1 https://github.com/jimmyk1m/luci-app-autoredial
git clone --depth 1 https://github.com/Zesuy/luci-app-multi-login
git clone --depth 1 https://github.com/pengcong226/luci-app-easy-mwan3
git clone --depth 1 https://github.com/hzy306016819/luci-app-backup
#git clone --depth 1 https://github.com/0x5826/luci-app-flowproxy flowproxy1 && mv -n flowproxy1/*flowproxy ./; rm -rf flowproxy1
git clone --depth 1 https://github.com/jlzsss/luci-app-sxray
git clone --depth 1 https://github.com/marinierb/luci-app-connected connected1 && mv -n connected1/*connected ./; rm -rf connected1
git clone --depth 1 https://github.com/hellodk34/luci-app-pasteanytext
git clone --depth 1 https://github.com/luunarrr/luci-app-hysteria
git clone --depth 1 https://github.com/letmebe/luci-app-block-host
git clone --depth 1 https://github.com/nooblk-98/luci-app-netstat
git clone --depth 1 https://github.com/kinmeic/luci-app-naived
git clone --depth 1 https://github.com/kenzok8/openwrt-clashoo clashoo1 && mv -n clashoo1/*clashoo ./; rm -rf clashoo1
git clone --depth 1 https://github.com/tpxcer/MiniGate
git clone --depth 1 https://github.com/tpxcer/openwrt-crossdesk-server crossdesk1 && mv -n crossdesk1/package/*crossdesk* ./; rm -rf crossdesk1
#git clone --depth 1 https://github.com/lianzeliu/crossdesk-openwrt crossdesk2 && mv -n crossdesk2/*crossdesk* ./; rm -rf crossdesk2
git clone --depth 1 https://github.com/debugdoctor/luci-app-chinesecalendar
git clone --depth 1 https://github.com/qsyqn1/luci-app-onlineupgrade
#git clone --depth 1 https://github.com/qaz69s/luci-app-panda panda1 && mv -n panda1/*panda ./; rm -rf panda1
#git clone --depth 1 https://github.com/qaz69s/OpenWrt-kiwi kiwi1 && mv -n kiwi1/*kiwi ./; rm -rf kiwi1
#git_sparse_clone master "https://github.com/qaz69s/openwrt-build" "qazpack" package/komari package/luci-app-komari package/luci-app-panda package/luci-app-pi package/luci-app-sheep package/panda package/pi package/sheep
git clone --depth 1 https://github.com/ssreekanth/luci-app-parentalcontrol
git clone --depth 1 https://github.com/weicaixian86/luci-app-pingpacket pingpacket1 && mv -n pingpacket1/*pingpacket ./; rm -rf pingpacket1
git clone --depth 1 https://github.com/smallprogram/luci-app-ghfu ghfu1 && mv -n ghfu1/*ghfu ./; rm -rf ghfu1
git clone --depth 1 https://github.com/qimaoww/luci-app-lanspeed lanspeed1 && mv -n lanspeed1/applications/luci-app-lanspeed lanspeed1/net/lanspeedd ./; rm -rf lanspeed1
git clone --depth 1 https://github.com/Antecer/luci-app-devgate devgate1 && mv -n devgate1/*devgate ./; rm -rf devgate1
git clone --depth 1 https://github.com/mokanove/luci-app-pm
git clone --depth 1 https://github.com/Boos4721/luci-app-hermes
#git clone --depth 1 https://github.com/small-white-rabbit/luci-app-Devicemaster
git_sparse_clone mian "https://github.com/small-white-rabbit/Wax206-Actions" "Wax206pack" wax206/packages/luci-app-devicemaster
#git clone --depth 1 https://github.com/ansun1714/luci-app-qmodem-failover
git clone --depth 1 https://github.com/nue-mic/luci-app-frp-mgr frp1 && mv -n frp1/luci-app-* ./; rm -rf frp1
git clone --depth 1 https://github.com/zhete/luci-app-clientmanager
git clone --depth 1 https://github.com/migee99/luci-app-clientstatus clientstatus1 && mv -n clientstatus1/*clientstatus ./; rm -rf clientstatus1
git clone --depth 1 https://github.com/AoXIUy/luci-app-ipv6check
git clone --depth 1 https://github.com/qimaoww/luci-app-qddns qddns1 && mv -n qddns1/applications/luci-app-qddns qddns1/net/qddns ./; rm -rf qddns1
git clone --depth 1 https://github.com/haixing1001/luci-app-singbox-server singbox1 && mv -n singbox1/luci-app-singbox-server ./; rm -rf singbox1
git clone --depth 1 https://github.com/BlueSky16st/luci-app-flowlens
git clone --depth 1 https://github.com/home16668/luci-app-quickfile-go quickfile2 && mv -n quickfile2/luci-app-quickfile-go ./; rm -rf quickfile2
git clone --depth 1 https://github.com/hello-yunshu/luci-app-cloudflare-ip cloudflare2 && mv -n cloudflare2/package/luci-app-cloudflare-ip ./; rm -rf cloudflare2
git clone --depth 1 https://github.com/hello-yunshu/luci-app-nginx-manager
git clone --depth 1 https://github.com/hello-yunshu/luci-app-upnp-nat-relay
git clone --depth 1 https://github.com/r1172464137/luci-app-devman devman2 && mv -n devman2/*devman ./; rm -rf devman2
git clone --depth 1 https://github.com/szwjp/luci-app-nginx-console
#git clone --depth 1 https://github.com/svenshi/luci-app-oxidns
#git clone --depth 1 https://github.com/hahaher123/luci-app-oxidns
#git clone --depth 1 https://github.com/Arthur97172/luci-app-oxidns
git clone --depth 1 https://github.com/NetForgeCN/luci-app-oxidns
git clone --depth 1 https://github.com/NetForgeCN/luci-app-atomdns atomdns1 && mv -n atomdns1/*atomdns* ./; rm -rf atomdns1
git clone --depth 1 https://github.com/looong-cat/luci-app-netbird netbird1 && mv -n netbird1/*netbird ./; rm -rf netbird1
git clone --depth 1 https://github.com/c2h2/luci-app-photondns photondns1 && mv -n photondns1/openwrt/*photondns* ./; rm -rf photondns1
git clone --depth 1 https://github.com/luanmuc/luci-app-systools
#git clone --depth 1 https://github.com/1391959853/luci-app-usbmodem
#监控公网
git clone --depth 1 https://github.com/chmod740/luci-app-monitor
git clone --depth 1 https://github.com/kinmeic/luci-app-bypass
git clone --depth 1 https://github.com/permails/luci-app-rustdeskd
git clone --depth 1 https://github.com/rule2c/luci-app-netcontrol netcontrol1 && mv -n netcontrol1/luci-app-netcontrol ./; rm -rf netcontrol1
git clone --depth 1 https://github.com/permails/luci-app-diskbox
#git clone --depth 1 https://github.com/haitun001/luci-app-monitor
git clone --depth 1 https://github.com/whzhni1/luci-app-harbor-file-pro harbor1 && mv -n harbor1/luci-app-harbor-file-pro ./; rm -rf harbor1
git clone --depth 1 https://github.com/System32X-code/luci-app-wanip-selector
git clone --depth 1 https://github.com/sanwei2493313866-wq/luci-app-autosign
git clone --depth 1 https://github.com/lyl2dora/luci-app-settings
git clone --depth 1 https://github.com/rothdren-lion/luci-app-route-tool
git clone --depth 1 https://github.com/xiaokeikei/luci-app-wan-latency
git clone --depth 1 https://github.com/LianXia233/luci-app-netmonitor
git clone --depth 1 https://github.com/liuyuhao1023/luci-app-ups-manager
git clone --depth 1 https://github.com/Arthur97172/luci-app-substore
#git clone --depth 1 https://github.com/XiaoHaiSly/luci-app-substore
git clone --depth 1 https://github.com/blueveryday/luci-app-iptv-tool
git clone --depth 1 https://github.com/170134536/luci-app-migu-iptv
git clone --depth 1 https://github.com/LQ44AP/luci-app-iptv-scan
git clone --depth 1 https://github.com/myc2002/luci-app-frpc-multi
#git clone --depth 1 https://github.com/a841603239/luci-app-easyfrp
#git clone --depth 1 https://github.com/170134536/luci-app-workbuddy
git clone --depth 1 https://github.com/altman08/luci-app-virtualhere virtualhere1 && mv -n virtualhere1/luci-app-virtualhere ./; rm -rf virtualhere1
#git clone --depth 1 https://github.com/hhCodingCat/luci-app-shellcrash
git clone --depth 1 https://github.com/sbitoh/luci-app-dailyreport
git clone --depth 1 https://github.com/eamonxg/luci-theme-shadcn
git clone --depth 1 https://github.com/urbanescavenger/CFPick luci-app-cfpick
git clone --depth 1 https://github.com/Tom13908/luci-app-trusted
git clone --depth 1 https://github.com/Shuery-Shuai/LuciRtfwUpgrade LuciRtfwUpgrade1 && mv -n LuciRtfwUpgrade1/luci-app-rtfwupgrade ./; rm -rf LuciRtfwUpgrade1
git clone --depth 1 https://github.com/LianXia233/luci-app-smartmwan
git clone --depth 1 https://github.com/xuyongroger/luci-app-server-ctl server-ctl1 && mv -n server-ctl1/luci-app-server-ctl ./; rm -rf server-ctl1
git clone --depth 1 https://github.com/meesii/luci-app-webrtc-guard
git clone --depth 1 https://github.com/altman08/luci-app-shellinabox shellinabox1 && mv -n shellinabox1/*shellinabox shellinabox1/net/shellinabox ./; rm -rf shellinabox1
git clone --depth 1 https://github.com/w9315273/luci-app-pulse
#git clone --depth 1 https://github.com/ringer520/luci-app-tidynet tidynet1 && mv -n tidynet1/*tidynet ./; rm -rf tidynet1
#git clone --depth 1 https://github.com/rheatin/luci-app-clientblock
git clone --depth 1 https://github.com/rheatin/luci-app-languard
git clone --depth 1 https://github.com/LianXia233/luci-app-chfs chfs1 && mv -n chfs1/*chfs ./; rm -rf chfs1
git clone --depth 1 https://github.com/YunHair/luci-app-gately-plus gately1 && mv -n gately1/*gately* ./; rm -rf gately1
git clone --depth 1 https://github.com/GitHubjunjun/luci-app-traffic
#https://github.com/shb110119/luci-app-traffic
#git clone --depth 1 https://github.com/r1172464137/luci-app-smartroute
git clone --depth 1 https://github.com/r1172464137/luci-app-handoff
git clone --depth 1 https://github.com/Wenjw28/luci-app-reboot reboot1 && mv -n reboot1/*reboot* ./; rm -rf reboot1
git clone --depth 1 https://github.com/xuanranran/luci-app-device-access
git clone --depth 1 https://github.com/szwjp/luci-app-ipsec-vpnd
git clone --depth 1 https://github.com/OpenSourceVision/luci-app-wrtbox
git clone --depth 1 https://github.com/OpenSourceVision/luci-app-wrtmimi
git clone --depth 1 https://github.com/iiibeloved/luci-app-menusort
git clone --depth 1 https://github.com/Peanut7255/luci-app-autobackup
git clone --depth 1 https://github.com/kasuga77/luci-app-kiri kiri1 && mv -n kiri1/*kiri* ./; rm -rf kiri1
git clone --depth 1 https://github.com/tuntun2019/luci-app-pushtools
git clone --depth 1 https://github.com/kunxiang1/luci-app-lanmon
git clone --depth 1 https://github.com/wn2try/luci-app-ptb ptb1 && mv -n ptb1/*ptb* ./; rm -rf ptb1
git clone --depth 1 https://github.com/Cipher2020/luci-app-terminal-manager
git clone --depth 1 https://github.com/janany520/luci-app-samba-gui
git clone --depth 1 https://github.com/Arthur97172/luci-app-switch-manager
git clone --depth 1 https://github.com/Arthur97172/luci-app-online-upgrade
#git clone --depth 1 https://github.com/Arthur97172/luci-app-dashboard
git clone --depth 1 https://github.com/Arthur97172/luci-app-sysdashboard
git clone --depth 1 https://github.com/Arthur97172/luci-app-adguardhome-plus
git clone --depth 1 https://github.com/Arthur97172/luci-app-tasks
git clone --depth 1 https://github.com/Arthur97172/luci-app-smartnetpilot
git clone --depth 1 https://github.com/Arthur97172/luci-app-meshassistant
git clone --depth 1 https://github.com/huladabang/luci-theme-maofan maofan1 && mv -n maofan1/packages/* ./; rm -rf maofan1
git clone --depth 1 https://github.com/waynesg/luci-theme-flux
git clone --depth 1 https://github.com/cheneylaw/luci-theme-lusion
git clone --depth 1 https://github.com/52Lxcloud/luci-theme-lxinwrt
git clone --depth 1 https://github.com/mindwolf80/luci-theme-aether
git clone --depth 1 https://github.com/huladabang/luci-app-device-gateway
#https://github.com/tian4546/luci-app-device-gateway
git clone --depth 1 https://github.com/mrjoechen/luci-theme-carbon
git clone --depth 1 https://github.com/itsmaiGe/luci-theme-7dollar
git clone --depth 1 https://github.com/zzsj0928/luci-theme-liquid
git clone --depth 1 https://github.com/hakureiyuyuko/luci-theme-ctmodem ctmodem1 && mv -n ctmodem1/*ctmodem* ./; rm -rf ctmodem1
#git clone --depth 1 https://github.com/ps2zhuantou/luci-app-sidebypass sidebypass1 && mv -n sidebypass1/*sidebypass* ./; rm -rf sidebypass1
git clone --depth 1 https://github.com/charleschan2006-alias/luci-app-opengnb
git clone --depth 1 https://github.com/sammy0101/luci-app-cfip
git clone --depth 1 https://github.com/MoyuyuZZZ/luci-app-mosdns-ui
git clone --depth 1 https://github.com/tcpqueue/luci-app-easynet
git clone --depth 1 https://github.com/Wenjw28/luci-app-ontoneshot
git clone --depth 1 https://github.com/weicaixian86/luci-app-statedata
git clone --depth 1 https://github.com/traceless/luci-app-wgmanager wgmanager1 && mv -n wgmanager1/*wgmanager* ./; rm -rf wgmanager1
git clone --depth 1 https://github.com/sukibayashi/luci-app-yukika
git clone --depth 1 https://github.com/cheery-wen/luci-app-runner
git clone --depth 1 https://github.com/traceless/luci-app-lumen lumen1 && mv -n lumen1/*lumen* ./; rm -rf lumen1
git clone --depth 1 https://github.com/kiddin9/luci-app-log
git clone --depth 1 https://github.com/Lang-Ke/luci-app-cnsplit
git clone --depth 1 https://github.com/coffeelb/luci-app-fastwg
git clone --depth 1 https://github.com/coffeelb/luci-app-fastovpn
git clone --depth 1 https://github.com/fu5502/luci-app-cf-optimize
git clone --depth 1 https://github.com/laoztower/luci-app-simplemesh
git clone --depth 1 https://github.com/ywgf88/luci-app-monitor_passwall2
git clone --depth 1 https://github.com/pg-go/luci-app-devicemanager devicemanager1 && mv -n devicemanager1/*devicemanager* ./; rm -rf devicemanager1
git clone --depth 1 https://github.com/ghlpro/luci-app-rustdesk-server
git clone --depth 1 https://github.com/wukongdaily/luci-app-run run1 && mv -n run1/*run* ./; rm -rf run1
git clone --depth 1 https://github.com/Arthur97172/luci-app-amneziawg
#https://github.com/BearHero520/luci-app-amneziawg
git clone --depth 1 https://github.com/DawkliCrypto/luci-app-https-gateway
git clone --depth 1 https://github.com/sxlwzl/luci-app-gateway-switch
git clone --depth 1 https://github.com/yinchenglu/istoreos-vlan vlan1 && mv -n vlan1/*vlan* ./; rm -rf vlan1

git_sparse_clone openwrt-25.12 "https://github.com/immortalwrt/packages" "immpack" net/cdnspeedtest net/dae net/daed net/rustdesk-server net/zerotier net/gost net/n2n
git_sparse_clone openwrt-25.12 "https://github.com/immortalwrt/luci" "immluci" applications/luci-app-autoreboot applications/luci-app-dae applications/luci-app-daed applications/luci-app-zerotier applications/luci-app-gost applications/luci-app-n2n
#git clone --depth 1 https://github.com/kenzok78/luci-app-gost
sed -i 's/system/services/g' luci-app-autoreboot/root/usr/share/luci/menu.d/luci-app-autoreboot.json
git_sparse_clone openwrt-25.12 "https://github.com/openwrt/packages" "25packages" net/curl net/dufs
sed -i 's/default LIBCURL_MBEDTLS/default LIBCURL_OPENSSL/g' curl/Config.in
sed -i 's/title": "daed/title": "DAED/g' luci-app-daed\/root/usr/share/luci/menu.d/luci-app-daed\.json
git_sparse_clone main "https://github.com/linkease/openwrt-app-actions" "linkeasepack" applications/luci-app-crossdesk applications/luci-app-codeserver applications/luci-app-dpanel applications/luci-app-gogs applications/luci-app-openwebui applications/luci-app-picoclaw-ng applications/luci-app-vaultwarden applications/luci-app-zdinnav
#git_sparse_clone main "https://github.com/istoreos/istore" "istorepack" luci/luci-app-store luci/luci-lib-taskd luci/luci-lib-xterm luci/taskd
#git_sparse_clone openwrt-24.10 "https://github.com/openwrt/luci" "24luci" modules/luci-lua-runtime
#!git_sparse_clone master "https://github.com/coolsnowwolf/packages" "ledepack" net/frp
#!git_sparse_clone master "https://github.com/coolsnowwolf/luci" "ledeluci" applications/luci-app-frpc applications/luci-app-frps
#!sed -i 's/Frp Setting/Frpc/g' luci-app-frpc/luasrc/controller/frp.lua
#!sed -i 's#internet.*#internet.")#g' luci-app-frps/luasrc/model/cbi/frps/common.lua
#!sed -i 's#internet.*#internet."#g' luci-app-frps/po/zh-cn/frps.po
#sed -i "s#<br/><a href=\"https://github.com/fatedier/frp\" target=\"_blank\">Github 项目地址</a>##g" luci-app-frps/po/zh-cn/frps.po
#git_sparse_clone other "https://github.com/Lienol/openwrt-package" "lienolother" lean/luci-app-autoreboot
#sed -i 's/system/services/g' luci-app-autoreboot/luasrc/controller/autoreboot.lua
#git_sparse_clone main "https://github.com/Lienol/openwrt-package" "lienol" luci-app-socat
#git_sparse_clone main "https://github.com/kenzok8/small-package/" "kenzok8" adguardhome luci-app-adguardhome

sed -i \
-e 's?include \.\./\.\./\(lang\|devel\|net\|utils\)?include $(TOPDIR)/feeds/packages/\1?' \
-e 's?\.\./\.\./luci.mk?$(TOPDIR)/feeds/luci/luci.mk?' \
*/Makefile

rm -rf ./*/.git ./*/.gitattributes ./*/.svn ./*/.github ./*/.gitignore create_acl_for_luci.err create_acl_for_luci.ok create_acl_for_luci.warn
exit 0

