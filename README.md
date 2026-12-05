# Ridge for LuCI

Ridge is a light dashboard theme for the Arcadyan AW1000. It uses a collapsible LuCI sidebar with outline icons, blue controls and a local copy of Inter. The package targets OpenWrt 25.12 with APK. It uses the installed LuCI Bootstrap theme for shared controls and sign-in behavior.

## Install on NoobWRT

Download the [prebuilt APK](luci-theme-ridge-1.0.0-r4.apk) and copy it to the router. Use your router's address in place of `192.168.1.1`.

```sh
scp -O luci-theme-ridge-1.0.0-r4.apk root@192.168.1.1:/tmp/
```

On the router, install the unsigned local package.

```sh
apk add --allow-untrusted /tmp/luci-theme-ridge-1.0.0-r4.apk
```

In LuCI, go to **System → System → Language and Style**, choose **Ridge** under **Design**, then **Save & Apply**. You can select **NoobWrt** in the same menu to switch back. To switch back from SSH, run:

```sh
uci set luci.main.mediaurlbase=/luci-static/noobwrt
uci commit luci
```

Refresh LuCI after switching. To remove the theme, run `apk del luci-theme-ridge` on the router. If Ridge is still selected, the package selects NoobWrt if registered, or Bootstrap.

## Build from source for NoobWrt or OpenWrt

From the root of an OpenWrt 25.12 or compatible NoobWrt build tree with the LuCI feed installed, run the following. The package `Makefile` uses the theme files in `root/` and the registration scripts in `packaging/`.

```sh
git clone https://github.com/joelmacklow/AW1000-Theme-Ridge.git package/luci-theme-ridge
make menuconfig
```

Under **LuCI → Themes**, select `luci-theme-ridge` as `y` to include it in a firmware build or `m` to build a standalone APK. With a prepared toolchain, run `make package/luci-theme-ridge/compile V=s` to build the package only. The APK is written under `bin/packages/`.

To build an unsigned APK directly, run `./packaging/build-apk.sh /path/to/staging_dir/host/bin/apk` with the host APK tool from the OpenWrt 25.12 SDK or Image Builder. The package is written to `dist/`.

## License

Ridge's theme and packaging source is licensed under [Apache 2.0](LICENSE). The LuCI templates are adapted from Bootstrap at commit `128a781` and include the [LuCI attribution notice](root/usr/share/licenses/luci-theme-ridge/NOTICE).

Inter 4.1 is distributed under the [SIL Open Font License 1.1](root/www/luci-static/ridge/OFL.txt). The sidebar sprite uses Lucide 0.468.0 and includes the [Lucide ISC and Feather MIT notices](root/usr/share/licenses/luci-theme-ridge/LUCIDE-LICENSE).
