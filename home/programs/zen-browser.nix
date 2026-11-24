{ inputs, pkgs, ... }:
let
  firefox-addons = inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    inputs.zen-browser.homeModules.twilight-official
  ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    policies = {
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DontCheckDefaultBrowser = true;
      OfferToSaveLogins = false;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
      SanitizeOnShutdown = {
        FormData = true;
        Cache = true;
      };
    };

    profiles.default = {
      settings = {
        "zen.view.experimental-no-window-controls" = true;
        "zen.welcome-screen.seen" = true;
        "zen.urlbar.behavior" = "float";
        "browser.ctrlTab.sortByRecentlyUsed" = true;
        "browser.urlbar.resultMenu.keyboardAccessible" = false;

        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "devtools.debugger.remote-enabled" = true;
        "devtools.chrome.enabled" = true;

        # change these back to true ONLY when you want transparent browser.
        "zen.widget.linux.transparency" = false;
        "browser.tabs.allow_transparent_browser" = false;
      };

      presets.betterfox.enable = true;

      extensions = {
        packages = with firefox-addons; [
          ublock-origin
          yomitan
          vimium # the goat,.... if only it's not disabled in some certain sites :/
        ];
      };

      sine = {
        enable = true;
        mods = [
          "Zen Command Palette"
        ];
      };

      search = {
        force = true;
        default = "ddg"; # duckduckgo

        engines = {
          github = {
            name = "Github";
            urls = [ { template = "https://github.com/search?q={searchTerms}"; } ];
            definedAliases = [ "@gh" ];
          };
        };
      };

      userChrome = ''
        .zen-workspace-pinned-tabs-section,
        .zen-current-workspace-indicator,
        .pinned-tabs-container-separator,
        #back-button,
        #forward-button,
        #stop-reload-button,
        .titlebar-close,
        #zen-sidebar-splitter,
        #zen-sidebar-foot-buttons {
          display: none !important;
        }

        .urlbar-background {
          background: none !important;
          background-color: none !important;
        }

        #urlbar[open][zen-floating-urlbar="true"] {
          #urlbar-container:has(&) {
            background: none !important;
          }
        }

        .urlbar-input-box {
          text-align: center;
        }

        #zen-tabbox-wrapper {
          margin: 0 !important;
        }
      '';
    };
  };

  home.sessionVariables.MOZ_LEGACY_PROFILES = "1";
}
