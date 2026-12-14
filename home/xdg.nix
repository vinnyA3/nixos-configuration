{ inputs, homeUser, pkgs, ... }:
let
  xdgDefaultImageViewer = [ "imv.desktop" ];
in
{
  xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        xdg-desktop-portal-gtk
      ];

      config.common = {
        default = [ "gtk" ];
         "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };

    desktopEntries = {
      imv = {
        name = "imv";
        genericName = "lightweight image viewer";
        exec = "imv";
        type = "Application";
        terminal = false;
      };

      ytm = {
        name = "Youtube Music";
        genericName = "Youtube Music Web App";
        exec = "chromium --app=https://music.youtube.com/";
        icon = "/home/${homeUser}/Pictures/pfps/Reze.jpg";
        type = "Application";
        categories = [
          "WebBrowser"
          "Network"
        ];
        settings = {
          StartupWMClass = "chrome-music.youtube.com__-Profile_1";
        };
      };

      yt = {
        name = "Youtube";
        genericName = "Youtube Web App";
        exec = "chromium --app=https://youtube.com/";
        type = "Application";
        categories = [
          "WebBrowser"
          "Network"
        ];

        settings = {
          StartupWMClass = "chrome-youtube.com__-Profile_1";
        };
      };

      chatgpt = {
        name = "ChatGPT";
        genericName = "ChatGPT Web App";
        exec = "chromium --app=https://chatgpt.com/";
        icon = "/home/${homeUser}/Pictures/pfps/Crack.jpg";
        type = "Application";
        categories = [
          "WebBrowser"
          "Network"
        ];
        settings = {
          StartupWMClass = "chrome-chatgpt.com__-Profile_1";
          StartupNotify = "true";
        };
      };

      x = {
        name = "Xitter";
        genericName = "X Web App";
        exec = "chromium --app=https://x.com/";
        icon = "/home/${homeUser}/Pictures/pfps/Lain-2.png";
        type = "Application";
        categories = [
          "WebBrowser"
          "Network"
        ];
        settings = {
          StartupWMClass = "chrome-x.com__-Profile_1";
        };
      };
    };

    mime.enable = true;

    mimeApps = {
      enable = true;
      defaultApplications = (builtins.listToAttrs (
        map
          (v: {
            name = v;
            value = xdgDefaultImageViewer;
          })
          [
            "image/png"
            "image/jpg"
            "image/jpeg"
            "image/gif"
          ]
      )) // {
        "application/pdf" = [ "org.pwmt.zathura.desktop" ];
      };
    };
  };
}
