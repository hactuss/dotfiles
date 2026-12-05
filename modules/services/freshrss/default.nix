{...}: {
  services.freshrss = {
    enable = true;
    virtualHost = "0.0.0.0";
    baseUrl = "https://0.0.0.0";
    webserver = "nginx";
    defaultUser = "hactuss";
    authType = "none";
    # passwordFile = "/etc/secrets/freshrss";
    api.enable = true;
  };
}
