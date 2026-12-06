{ inputs, ... }: {
  flake-file.inputs.textfox = {
    url = "github:adriankarlen/textfox";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.error.programs.firefox = {
    homeManager = {
      imports = [ inputs.textfox.homeManagerModules.default ];

      textfox = {
        enable = true;
        profiles = [ "error" ];
        config = {
          displayTitles = false;
          font.family = "JetBrainsMono Nerd Font";
          extraConfig = ''
            menupopup {
                color-scheme: dark !important;
            }
          '';
        };
      };

      programs.firefox = {
        enable = true;

        policies = {
          # via mozilla.github.io/policy-templates
          DisableFirefoxAccounts = true;
          DisableFirefoxStudies = true;
          DisableFirefoxScreenshots = true;
          PrintingEnabled = false;
          OfferToSaveLogins = false;
          DisableProfileImport = true;
          AutofillAddressEnabled = false;
          AutofillCreditCardEnabled = false;
          PasswordManagerEnabled = false;
          Permissions = {
            Location = {
              Allow = [ ];
              BlockNewRequests = true;
            };
            Notifications = {
              Allow = [ ];
              BlockNewRequests = true;
            };
          };
          StartDownloadsInTempDirectory = true;
          GenerativeAI = {
            Enabled = false;
            Locked = true;
          };
          UserMessaging = {
            ExtensionRecommendations = false;
            FeatureRecommendations = false;
            UrlbarInterventions = false;
            SkipOnboarding = true;
            MoreFromMozilla = false;
            FirefoxLabs = false;
          };
          FirefoxSuggest.WebSuggestions = false;
          FirefoxHome = {
            Search = false;
            Weather = false;
            TopSites = true;
            SponsoredTopSites = false;
            Highlights = false;
            Pocket = false;
            Stories = false;
            SponsoredPocket = false;
            SponsoredStories = false;
            Snipets = false;
          };


          ExtensionSettings = {
            # ublock origin
            "uBlock0@raymondhill.net" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
              "default_area" = "menupanel";
            };

            # gesturefy
            "{506e023c-7f2b-40a3-8066-bc5deb40aebe}" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/gesturefy/latest.xpi";
              "default_area" = "menupanel";
            };

            # res
            "jid1-xUfzOsOFlzSOXg@jetpack" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/reddit-enhancement-suite/latest.xpi";
              "default_area" = "menupanel";
            };

            # everforest-dark theme
            "{c0f86627-5243-4bf4-a522-a41ed12f1737}" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/everforest-dark-official/latest.xpi";
            };

            # sidebery
            "{3c078156-979c-498b-8990-85f7987dd929}" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/sidebery/latest.xpi";
              "default_area" = "menupanel";
            };

            # 1password
            "{d634138d-c276-4fc8-924b-40a0ea21d284}" = {
              "installation_mode" = "normal_installed";
              "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/1password-x-password-manager/latest.xpi";
              "default_area" = "navbar";
            };
          };
        };

        profiles.error = {
          settings = {
            "extensions.autoDisableScopes" = 0;
          };
          bookmarks = {
            force = true;
            settings = [{
              toolbar = true;
              bookmarks = [
                {
                  name = "nix packages";
                  url = "https://search.nixos.org/packages";
                }
                {
                  name = "hm options";
                  url = "https://home-manager-options.extranix.com";
                }
              ];
            }];
          };
        };
      };
    };
  };
}
