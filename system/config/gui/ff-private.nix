{pkgs}: {
  id = 0;

  extensions.packages = [
    pkgs.nur.repos.rycee.firefox-addons.ublock-origin
  ];

  search = {
    force = true;
    default = "ddg";
    engines = {
      "bing".metaData.hidden = true;
      "google".metaData.hidden = true;
    };
  };

  bookmarks = {
    force = true;
    settings = [
      {
        toolbar = true;
        bookmarks = [
          {
            name = "tuta";
            url = "https://app.tuta.com/";
          }
          {
            name = "kdrive";
            url = "https://ksuite.infomaniak.com/";
          }
          {
            name = "banque postale";
            url = "https://labanquepostale.fr";
          }
          {
            name = "caisse d'épargne";
            url = "https://www.caisse-epargne.fr/";
          }
          {
            name = "mutuelle";
            url = "https://adherents.acpsgestion.com";
          }
          {
            name = "element";
            url = "https://app.element.io/";
          }
          {
            name = "misc";
            bookmarks = [
              {
                name = "consensus";
                url = "https://consensus.app/";
              }
              {
                name = "our world in data";
                url = "https://ourworldindata.org/";
              }
              {
                name = "poligraph";
                url = "https://poligraph.fr/";
              }
            ];
          }
        ];
      }
    ];
  };

  settings = {
    # Hide some search engines in top searchbar
    "browser.search.hiddenOneOffs" = "Google,Bing";
    # Set the download directory
    "browser.download.dir" = "/home/tristan/Downloads";
    # Ask where to download anyway
    "browser.download.useDownloadDir" = false;
    # Prefere websites to use dark theme
    "layout.css.prefers-color-scheme.content-override" = 0;
    # Send a "Do not track" signal to websites
    "privacy.donottrackheader.enabled" = true;
    # Disable mozilla telemetry
    "datareporting.healthreport.uploadEnabled" = false;
    # Disable mozilla studies
    "app.shield.optoutstudies.enabled" = false;
    # Enable extensions by default
    "extensions.autoDisableScopes" = 0;
    # Disable saving passwords
    "signon.rememberSignons" = false;
  };
}
