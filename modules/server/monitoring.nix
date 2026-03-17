{ config, pkgs, lib, ... }:

let
  cfg = config.roles.server;
in
{
  config = lib.mkIf cfg {
    services.prometheus.exporters.node = {
      enable = true;
      listenAddress = "127.0.0.1";
      port = 9100;
      enabledCollectors = [ "systemd" "hwmon" ];
    };

    services.victoriametrics = {
      enable = true;
      listenAddress = "127.0.0.1:8428";
      retentionPeriod = "12";
    };

    services.victorialogs = {
      enable = true;
      listenAddress = "127.0.0.1:9428";
    };

    services.opentelemetry-collector = {
      enable = true;
      package = pkgs.opentelemetry-collector-contrib;
      settings = {
        receivers = {
          hostmetrics = {
            collection_interval = "15s";
            scrapers = {
              cpu = {};
              disk = {};
              filesystem = {};
              load = {};
              memory = {};
              network = {};
              paging = {};
              processes = {};
            };
          };
          prometheus = {
            config = {
              scrape_configs = [
                {
                  job_name = "victoriametrics";
                  scrape_interval = "15s";
                  static_configs = [{
                    targets = [ "127.0.0.1:8428" ];
                  }];
                }
                {
                  job_name = "node";
                  scrape_interval = "15s";
                  static_configs = [{
                    targets = [ "127.0.0.1:9100" ];
                  }];
                }
              ];
            };
          };
          journald = {
            all = true;
          };
        };
        processors = {
          batch = {};
        };
        exporters = {
          prometheusremotewrite = {
            endpoint = "http://127.0.0.1:8428/api/v1/write";
          };
          otlphttp = {
            endpoint = "http://127.0.0.1:9428/insert/opentelemetry";
          };
        };
        service = {
          pipelines = {
            metrics = {
              receivers = [ "hostmetrics" "prometheus" ];
              processors = [ "batch" ];
              exporters = [ "prometheusremotewrite" ];
            };
            logs = {
              receivers = [ "journald" ];
              processors = [ "batch" ];
              exporters = [ "otlphttp" ];
            };
          };
        };
      };
    };

    services.grafana = {
      enable = true;
      settings = {
        server = {
          http_addr = "127.0.0.1";
          http_port = 3000;
        };
      };
      provision = {
        enable = true;
        datasources.settings.datasources = [
          {
            name = "VictoriaMetrics";
            type = "prometheus";
            url = "http://127.0.0.1:8428";
            isDefault = true;
          }
        ];
        dashboards.settings.providers = [
          {
            name = "default";
            type = "file";
            options.path = ./grafana-dashboards;
          }
        ];
      };
    };
  };
}
