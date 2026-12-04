{config, ...}: {
  programs.firefox = {
    enable = true;
    languagePacks = [
      "en-US"
      "de"
    ];

    policies = {
      # Feature Disabling
      DisableAppUpdate = true;
      DisableSystemAddonUpdate = true;
      DisableBuiltinPDFViewer = false;
      DisableFirefoxStudies = true;
      DisableFirefoxAccounts = false;
      DisableFirefoxScreenshots = true;
      DisableForgetButton = true;
      DisableMasterPasswordCreation = true;
      DisableProfileImport = true;
      DisableProfileRefresh = true;
      DisableSetDesktopBackground = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DisableFormHistory = true;
      DisablePasswordReveal = true;
      DisableFeedbackCommands = true;
      PasswordManagerEnabled = false;

      # AI
      GenerativeAI.Enabled = false;
      AIControls.Default.Value = "blocked";

      # VPN
      IPProtectionAvailable = false;

      # UI and Behavior
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      TranslateEnabled = false;
      Homepage.StartPage = "none";
      DisplayMenuBar = "default-off";
      DisplayBookmarksToolbar = "never";
      DontCheckDefaultBrowser = true;
      HardwareAcceleration = false;
      OfferToSaveLogins = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      NoDefaultBookmarks = true;
      DefaultDownloadDirectory = "${config.home.homeDirectory}/Downloads";

      # Extensions
      ExtensionSettings = let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in {
        "*".installation_mode = "blocked";

        "uBlock0@raymondhill.net" = {
          # UBlock
          install_url = moz "uBlock0@raymondhill.net";
          installation_mode = "force_installed";
          updates_disabled = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          # Bitwarden
          install_url = moz "{446900e4-71c2-419f-a6a7-df9c091e268b}";
          installation_mode = "force_installed";
          updates_disabled = true;
        };
        "addon@darkreader.org" = {
          # DarkReader
          install_url = moz "addon@darkreader.org";
          installation_mode = "force_installed";
          updates_disabled = true;
        };
        "{32aac792-0421-4e99-917a-c849311377ce}" = {
          # RosePine Moon
          install_url = moz "{32aac792-0421-4e99-917a-c849311377ce}";
          installation_mode = "force_installed";
          updates_disabled = true;
        };
      };

      # Extension configuration
      "3rdparty".Extensions = {
        "uBlock0@raymondhill.net".adminSettings = {
          userSettings = rec {
            uiTheme = "dark";
            cloudStorageEnabled = false;
            contextMenuEnabled = false;
          };

          selectedFilterLists = [
            "user-filters"
            "ublock-filters"
            "ublock-badware"
            "ublock-privacy"
            "ublock-quick-fixes"
            "ublock-unbreak"
            "easylist"
            "easyprivacy"
            "urlhaus-1"
            "plowe-0"
            "fanboy-cookiemonster"
            "ublock-cookies-easylist"
            "fanboy-social"
            "ublock-annoyances"
          ];
        };
      };
    };
  };
}
