{
  lib,
  mkLxgwFont,
  fetchurl,
  p7zip,
}:

let
  srcs = lib.importJSON ./sources.json;

  fonts = {
    pengli-wenkai = {
      fontName = "PengliWenKai-Regular";
      repoName = "Pengli";
      meta.description = "Open-source Chinese font derived from LXGW WenKai font based on GB/Z 40637-2021 Standard";
    };

    zhenkai = {
      fontName = "LXGWZhenKaiSlabGB-Regular";
      repoName = "LxgwZhenKai";
      meta.description = "Bolder weight, AI-assisted font derived from LXGW Wenkai";
    };

    xiaolai = {
      fontName = "Xiaolai-Regular";
      repoName = "kose-font";
      meta.description = "Open-source Chinese Font derived from SetoFont";
    };
    xiaolai-mono = {
      fontName = "XiaolaiMono-Regular";
      repoName = "kose-font";
      meta.description = "Open-source Chinese Font derived from SetoFont";
    };

    yozai = {
      fontName = "Yozai-Regular";
      repoName = "yozai-font";
      meta.description = "Open-source Chinese font derived from Y.OzFont";
    };
    yozai-light = {
      fontName = "Yozai-Light";
      repoName = "yozai-font";
      meta.description = "Open-source Chinese font derived from Y.OzFont";
    };
    yozai-medium = {
      fontName = "Yozai-Medium";
      repoName = "yozai-font";
      meta.description = "Open-source Chinese font derived from Y.OzFont";
    };

    bright = {
      fontName = "LXGWBright";
      repoName = "LxgwBright";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Ysabeau font";
    };
    bright-gb = {
      fontName = "LXGWBrightGB";
      repoName = "LxgwBright";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Ysabeau font (GB Edition)";
    };
    bright-tc = {
      fontName = "LXGWBrightTC";
      repoName = "LxgwBright";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Ysabeau font (TC Edition)";
    };

    bright-code = {
      fontName = "LxgwBrightCode";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font";
    };
    bright-code-gb = {
      fontName = "LxgwBrightCodeGB";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font (GB Edition)";
    };
    bright-code-tc = {
      fontName = "LxgwBrightCodeTC";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font (TC Edition)";
    };
    bright-code-nf = {
      fontName = "LxgwBrightCodeNF";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font (NerdFont Edition)";
    };
    bright-code-nf-gb = {
      fontName = "LxgwBrightCodeNFGb";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font (NerdFont GB Edition)";
    };
    bright-code-nf-tc = {
      fontName = "LxgwBrightCodeNFTc";
      repoName = "LxgwBright-Code";
      suffix = "7z";
      meta.description = "LXGW WenKai font merged with Monaspace Argon font (NerdFont TC Edition)";
    };

    marker-gothic = {
      fontName = "LXGWMarkerGothic-Regular";
      repoName = "LxgwMarkerGothic";
      meta.description = "Open-source CJK font derived from Tanugo";
    };

    marker-gothic-kr = {
      fontName = "LXGWMarkerGothicKR-Regular";
      repoName = "LxgwMarkerGothicKR";
      meta.description = "Open-source CJK font derived from Tanugo (Korean Edition)";
    };

    seal = {
      fontName = "LxgwSeal-Regular";
      repoName = "LxgwSeal";
      meta.description = "Open-source Small Seal Script (Xiaozhuan) font, compatible with Unicode 18.0 Small Seal characters";
    };

    _975yuan = {
      fontName = "LXGW975YuanSC-400W";
      repoName = "975Yuan";
      meta.description = "Chinese Font Derived from Source Han Sans, Swei Gothic, Chiron Go Round TC and WenYuan Rounded";
    };
    _975yuan-medium = {
      fontName = "LXGW975YuanSC-500W";
      repoName = "975Yuan";
      meta.description = "Chinese Font Derived from Source Han Sans, Swei Gothic, Chiron Go Round TC and WenYuan Rounded";
    };
    _975yuan-bold = {
      fontName = "LXGW975YuanSC-700W";
      repoName = "975Yuan";
      meta.description = "Chinese Font Derived from Source Han Sans, Swei Gothic, Chiron Go Round TC and WenYuan Rounded";
    };

    _975hei-thin = {
      fontName = "LXGW975HeiSC-200W";
      repoName = "975Hei";
      meta.description = "Chinese Font Derived from Source Han Sans";
    };
    _975hei-light = {
      fontName = "LXGW975HeiSC-300W";
      repoName = "975Hei";
      meta.description = "Chinese Font Derived from Source Han Sans";
    };
    _975hei = {
      fontName = "LXGW975HeiSC-400W";
      repoName = "975Hei";
      meta.description = "Chinese Font Derived from Source Han Sans";
    };
    _975hei-medium = {
      fontName = "LXGW975HeiSC-500W";
      repoName = "975Hei";
      meta.description = "Chinese Font Derived from Source Han Sans";
    };
    _975hei-bold = {
      fontName = "LXGW975HeiSC-700W";
      repoName = "975Hei";
      meta.description = "Chinese Font Derived from Source Han Sans";
    };
  };
in

lib.mapAttrs (
  name:
  args@{
    fontName,
    repoName,
    suffix ? "ttf",
    ...
  }:
  mkLxgwFont (
    {
      inherit name fontName repoName;
      version = lib.removePrefix "v" srcs.${repoName}.version;
      src = fetchurl srcs.${repoName}.sources.${fontName};
      nativeBuildInputs = lib.optionals (suffix == "7z") [ p7zip ];
      meta.license = lib.licenses.ofl;
      passthru.updateScript = ./update.sh;
    }
    // args
  )
) fonts
