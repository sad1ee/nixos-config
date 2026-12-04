{config, ...}: {
  accounts = {
    email.accounts.mailbox = {
      primary = true;
      realName = "Sarah Sandler";
      userName = "sarah.sandler@mailbox.org";
      address = "sarah.sandler@mailbox.org";
      aliases = ["sad1ee@mailbox.org"];
      imap = {
        authentication = "login";
        host = "imap.mailbox.org";
        port = 993;
        tls.enable = true;
      };
      smtp = {
        authentication = "login";
        host = "smtp.mailbox.org";
        port = 465;
        tls.enable = true;
      };
      # gpg.key = "";
      thunderbird.enable = true;
      # thunderbird.settings = id: {
      #   "mail.server.server_${id}.check_new_mail" = false;
      # };
    };

    contact.accounts.mailbox = {
      remote = {
        type = "carddav";
        url = "https://dav.mailbox.org/carddav/32/";
        userName = "sarah.sandler@mailbox.org";
      };
      thunderbird.enable = true;
    };

    calendar.accounts.mailbox_kalender = {
      primary = true;
      remote = {
        type = "caldav";
        url = "https://dav.mailbox.org/caldav/Y2FsOi8vMC8zMQ/";
        userName = "sarah.sandler@mailbox.org";
      };
      thunderbird.enable = true;
      thunderbird.color = "#eb6f92";
    };
    calendar.accounts.mailbox_social = {
      remote = {
        type = "caldav";
        url = "https://dav.mailbox.org/caldav/Y2FsOi8vMC82Nw/";
        userName = "sarah.sandler@mailbox.org";
      };
      thunderbird.enable = true;
      thunderbird.color = "#f6c177";
    };
    calendar.accounts.mailbox_block = {
      remote = {
        type = "caldav";
        url = "https://dav.mailbox.org/caldav/Y2FsOi8vMC85NQ/";
        userName = "sarah.sandler@mailbox.org";
      };
      thunderbird.enable = true;
      thunderbird.color = "#c4a7e7";
    };
    calendar.accounts.mailbox_geburtstage = {
      remote = {
        type = "caldav";
        url = "https://dav.mailbox.org/caldav/Y2FsOi8vMS8w/";
        userName = "sarah.sandler@mailbox.org";
      };
      thunderbird.enable = true;
      thunderbird.color = "#ea9a97";
    };
  };

  # programs.gpg = {
  #   enable = true;
  #   publicKeys.mailbox.text = "";
  # };
  #
  # services.gpg-agent = {
  #   enable = true;
  # }

  programs.thunderbird = {
    enable = true;
    languagePacks = [
      "en-US"
      "de"
    ];

    policies = {
      # Feature Disabling
      DisableAppUpdate = true;
      DisableSystemAddonUpdate = true;
      DisableMasterPasswordCreation = true;
      DisableTelemetry = true;
      DisablePasswordReveal = true;
      # UI and Behavior
      HardwareAcceleration = false;
      # OfferToSaveLogins = false;
      RequestedLocales = "en-US,de";
      DefaultDownloadDirectory = "${config.home.homeDirectory}/Downloads";
    };

    # settings = {
    #   "calendar.alarms.playsound" = false;
    #   "calendar.alarms.show" = false;
    #   "calendar.date.format" = 1;
    #   "calendar.item.editInTab" = true;
    #   "calendar.view.dayendhour" = 18;
    #   "calendar.view.visiblehours" = 8;
    #   "calendar.week.start" = 1;
    #   "mail.shell.checkDefaultClient" = false;
    #   "mail.spam.manualMark" = true;
    #   "mail.spellcheck.inline" = false;
    #   "general.smoothScroll" = true;
    #   "mailnews.start_page.enabled" = false;
    #   "network.cookie.cookieBehavior" = 3;
    #   "messenger.startup.action" = 0;
    #   "mail.appearance.accentColor" = "pink";
    #   "mail.e2ee.auto_disable" = true;
    #   "mail.e2ee.auto_enable" = true;
    #   "mail.collect_email_address_outgoing" = false;
    # };

    profiles.default = {
      isDefault = true;
      search.default = "ddg";
      search.privateDefault = "ddg";
      search.force = true;
      accountsOrder = ["mailbox"];
      calendarAccountsOrder = [
        "mailbox_kalender"
        "mailbox_social"
        "mailbox_block"
        "mailbox_geburtstage"
      ];
    };
  };
}
