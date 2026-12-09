{ config, pkgs, inputs, ... }:
{

  imports = [
    inputs.zen-browser.homeModules.twilight
  ];

  home.packages = [
    pkgs.mullvad-browser
  ];

  xdg.mimeApps = let
    associations = builtins.listToAttrs (map (name: {
        inherit name;
        value = let
          zen-browser = config.programs.zen-browser.package;
        in
          zen-browser.meta.desktopFileName;
      }) [
        "application/x-extension-shtml"
        "application/x-extension-xhtml"
        "application/x-extension-html"
        "application/x-extension-xht"
        "application/x-extension-htm"
        "x-scheme-handler/unknown"
        "x-scheme-handler/mailto"
        "x-scheme-handler/chrome"
        "x-scheme-handler/about"
        "x-scheme-handler/https"
        "x-scheme-handler/http"
        "application/xhtml+xml"
        "application/json"
        "text/plain"
        "text/html"
      ]);
  in {
    associations.added = associations;
    defaultApplications = associations;
  };

  programs.firefox.configPath = ".mozilla/firefox";

  programs.zen-browser = {
    configPath = ".zen";
    enable = true;
    profiles."default" = {
      containersForce = true;
      containers = {
        TW = {
          color = "purple";
          id=1;
        };
        BFH = {
          color = "red";
          id=2;
        };
        SR = {
          color = "blue";
          id=3;
        };
      };

      spacesForce = true;
      spaces = let
        containers = config.programs.zen-browser.profiles."default".containers;
      in {
        "Default" = {
          id = "c6de089c-410d-4206-961d-ab11f988d40a";
          position = 1000;
        };
        "Media" = {
          id = "cdd10fab-4fc5-494b-9041-325e5759195b";
          icon = "📺";
          position = 2000;
        };
        "Finance" = {
          id = "78aabdad-8aae-4fe0-8ff0-2a0c6c4ccc24";
          icon = "💸";
          position = 3000;
        };
      };
      extensions.packages =
        with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          ublock-origin
          enhanced-github
          sponsorblock
          multi-account-containers
        ];
    };
  };

  programs.chromium = {
    enable = true;
    package = pkgs.ungoogled-chromium;
  };

  programs.firefox = {
    enable = true;
    #package = nixpkgs-stable.legacyPackages.${pkgs.system}.firefox;

    profiles.normal = {
      name = "normal";
      isDefault = true;
      extensions.packages = with inputs.firefox-addons.packages.${pkgs.system}; [
        bitwarden
        ublock-origin
        sponsorblock
        floccus
        dearrow
      ];

      # referenced https://brainfucksec.github.io/firefox-hardening-guide
      settings = {
        # new tab page
        "browser.start.page" = 0; # blank
        # "browser.newtagpage..." do if using newtab page

        # geolocation
        "geo.provider.use_gpsd" = false;
        "geo.provider.use_geoclue" = false;
        
        # locale
        "intl.accept_languages" = "en-US, en";

        # updates
        "app.update.auto" = false;

        # addon recommendations
        "extensions.getAddons.showPane" = false;
        "extensions.htmlaboutaddons.recommendations.enabled" = false;
        "browser.discovery.enabled" = false;

        # telemetry
        "toolkit.coverage.opt-out" = true;
        "beacon.enabled" = false;
        # there's many more, see article

        # suggestions, autofill
        "browser.search.suggest.enabled" = false;
        "browser.urlbar.suggest.searches" = false;
        # reconsider the above if history not suggested
        "browser.formfill.enable" = false;
        # and more

        # passwords
        "signon.rememberSignons" = false;
        "signon.autofillForms" = false;
        "signon.formlessCapture.enabled" = false;

        # HTTPS
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_send_http_background_request" = false;

        # prompt for download
        "browser.download.useDownloadDir" = false;

        # disable extensions
        "extensions.pocket.enabled" = false;
        "extensions.Screenshots.disabled" = true;

        # webgl doesn't work, force it?
        # "webgl.force-enabled" = true;
      };
      search = {
        default = "google";
        force = true;

        engines = {
          "Nix Packages" = {
            urls = [{
              template = "https://search.nixos.org/packages";
              params = [
                { name = "type"; value = "packages"; }
                { name = "query"; value = "{searchTerms}"; }
              ];
            }];
            # icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "np" ];
          };
          "Home Manager Options" = {
            urls = [{
              template = "https://home-manager-options.extranix.com/";
              params = [
                { name = "query"; value = "{searchTerms}"; }
              ];
            }];
            definedAliases = [ "hm" ];
          };
          "youtube" = {
            urls = [{
              template = "https://www.youtube.com/results";
              params = [
                { name = "search_query"; value = "{searchTerms}"; }
              ];
            }];
            definedAliases = [ "yt" ];
          };

          "amazondotcom-us".metaData.hidden = true;
          "bing".metaData.hidden = true;
          "ddg".metaData.hidden = true;
          "ebay".metaData.hidden = true;
          "google".metaData.hidden = false;
        };
      };
    };
  };
}
