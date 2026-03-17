{ config, pkgs, lib, ... }:

let
  cfg = config.roles.server;
in
{
  config = lib.mkIf cfg {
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
        plugins = {
          allow_loading_unsigned_plugins = "victorialogs-datasource";
        };
      };
      provision = {
        enable = true;
        plugins = [
          {
            name = "victorialogs-datasource";
            url = "https://github.com/VictoriaMetrics/victorialogs-datasource/releases/download/v0.16.0/victorialogs-datasource-v0.16.0.zip";
          }
        ];
        datasources.settings.datasources = [
          {
            name = "VictoriaMetrics";
            type = "prometheus";
            url = "http://127.0.0.1:8428";
            isDefault = true;
          }
          {
            name = "VictoriaLogs";
            type = "victorialogs-datasource";
            url = "http://127.0.0.1:9428";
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
