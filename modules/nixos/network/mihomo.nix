{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.network'.mihomo;
  inherit (lib) mkEnableOption mkIf;

  rules = map (lib.removePrefix "- ") (
    lib.filter (lib.hasPrefix "- ") (lib.splitString "\n" (builtins.readFile ./mihomo-rules.yaml))
  );

  configYaml = lib.generators.toYAML { } {
    "mixed-port" = 7897;
    "allow-lan" = false;
    "bind-address" = "*";
    mode = "rule";
    "log-level" = "info";
    ipv6 = true;
    "unified-delay" = true;
    "tcp-concurrent" = true;
    "external-controller" = "127.0.0.1:9090";
    profile = {
      "store-selected" = true;
      "store-fake-ip" = true;
    };
    hosts = {
      "dns.alidns.com" = "223.6.6.6";
      "doh.pub" = "1.12.12.12";
    };
    tun = {
      enable = true;
      device = "Mihomo";
      stack = "mixed";
      mtu = 1500;
      "auto-route" = true;
      "auto-detect-interface" = true;
      "auto-redirect" = true;
      "strict-route" = false;
      "route-exclude-address" = [ ];
      "dns-hijack" = [ "any:53" ];
    };
    dns = {
      enable = true;
      listen = "127.0.0.1:1053";
      ipv6 = true;
      "enhanced-mode" = "fake-ip";
      "fake-ip-range" = "198.18.0.1/16";
      "fake-ip-range6" = "fdfe:dcba:9876::1/64";
      "fake-ip-filter-mode" = "blacklist";
      "fake-ip-filter" = [
        "*.lan"
        "*.local"
        "*.arpa"
        "time.*.com"
        "ntp.*.com"
        "+.market.xiaomi.com"
        "localhost.ptlogin2.qq.com"
        "*.msftncsi.com"
        "www.msftconnecttest.com"
        "github.com"
        "ssh.github.com"
      ];
      "default-nameserver" = [
        "system"
        "223.6.6.6"
        "8.8.8.8"
        "2400:3200::1"
        "2001:4860:4860::8888"
      ];
      "direct-nameserver" = [ ];
      "direct-nameserver-follow-policy" = true;
      nameserver = [
        "8.8.8.8"
        "https://doh.pub/dns-query"
        "https://dns.alidns.com/dns-query"
      ];
      "proxy-server-nameserver" = [
        "https://doh.pub/dns-query"
        "https://dns.alidns.com/dns-query"
        "tls://223.5.5.5"
      ];
      fallback = [ ];
      "fallback-filter" = {
        domain = [
          "+.google.com"
          "+.facebook.com"
          "+.youtube.com"
        ];
        geoip = true;
        "geoip-code" = "CN";
        ipcidr = [
          "240.0.0.0/4"
          "0.0.0.0/32"
        ];
      };
      "prefer-h3" = true;
      "respect-rules" = true;
      "use-hosts" = false;
      "use-system-hosts" = false;
    };
    "proxy-providers".airport = {
      type = "http";
      url = config.vaultix.placeholder."mihomo-sublink";
      path = "./providers/airport.yaml";
      proxy = "DIRECT";
      interval = 86400;
      header."User-Agent" = [ "mihomo/${pkgs.mihomo.version}" ];
      "health-check" = {
        enable = true;
        url = "http://www.apple.com/library/test/success.html";
        interval = 300;
      };
    };
    "proxy-groups" = [
      {
        name = "🚀 节点选择";
        type = "select";
        proxies = [ "♻️ 自动选择" ];
        use = [ "airport" ];
      }
      {
        name = "♻️ 自动选择";
        type = "url-test";
        use = [ "airport" ];
        url = "http://www.apple.com/library/test/success.html";
        interval = 300;
      }
    ];
    inherit rules;
  };
in
{
  options.network'.mihomo.enable = mkEnableOption "mihomo";
  config = mkIf cfg.enable {
    vaultix = {
      secrets."mihomo-sublink" = { };
      templates."mihomo.yaml" = {
        content = configYaml;
        mode = "0400";
      };
    };
    services.mihomo = {
      enable = true;
      tunMode = true;
      webui = pkgs.metacubexd;
      configFile = config.vaultix.templates."mihomo.yaml".path;
    };
    systemd.services.mihomo = {
      requires = [ "vaultix-activate.service" ];
      after = [ "vaultix-activate.service" ];
    };
  };
}
