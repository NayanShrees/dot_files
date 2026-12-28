{ ... }:

{
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      theme = "gruvbox";
      editor = {
        line-number = "relative";
        mouse = false;
        bufferline = "multiple";
        rulers = [
          80
          120
        ];
        true-color = true;

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };

        file-picker = {
          hidden = false;
        };

        lsp = {
          display-inlay-hints = true;
          display-messages = true;
        };

        soft-wrap.enable = true;

        statusline = {
          left = [
            "mode"
            "file-name"
            "read-only-indicator"
            "file-modification-indicator"
            "spinner"
          ];
          center = [
            "diagnostics"
            "workspace-diagnostics"
          ];
          right = [
            "version-control"
            "selections"
            "position"
            "position-percentage"
          ];
        };
      };
    };

    languages = {
      language-server = {
        haskell-language-server = {
          command = "haskell-language-server-wrapper";
          args = [ "--lsp" ];
          config.haskell = {
            formattingProvider = "fourmolu";
            cabalFormattingProvider = "cabal-gild";
            plugin = {
              ghcide-completions.config = {
                autoExtendOn = true;
                snippetsOn = true;
              };
            };
          };
        };

        harper-ls = {
          command = "harper-ls";
          args = [ "--stdio" ];
          config = {
            harper-ls = {
              dialect = "British";
            };
          };
        };

        ruff = {
          command = "ruff";
          args = [ "server" ];
        };

        ty = {
          command = "ty";
          args = [ "server" ];
        };
      };
      language = [
        {
          name = "c";
          language-servers = [
            "clangd"
            "harper-ls"
          ];
          formatter = {
            command = "clang-format";
          };
          auto-format = true;
        }

        {
          name = "cpp";
          language-servers = [
            "clangd"
            "harper-ls"
          ];
          formatter = {
            command = "clang-format";
          };
          auto-format = true;
        }

        {
          name = "cabal";
          language-servers = [
            {
              name = "haskell-language-server";
              except-features = [ "inlay-hints" ];
            }
            "harper-ls"
          ];
          auto-format = true;
        }

        {
          name = "css";
          formatter = {
            command = "prettier";
            args = [
              "--parser"
              "css"
            ];
          };
          auto-format = true;
        }

        {
          name = "haskell";
          language-servers = [
            "haskell-language-server"
            "harper-ls"
          ];
          auto-format = true;
        }

        {
          name = "json";
          language-servers = [ "harper-ls" ];
          formatter = {
            command = "prettier";
            args = [
              "--parser"
              "json"
            ];
          };
          auto-format = true;
        }

        {
          name = "python";
          language-servers = [
            "ty"
            "ruff"
            "harper-ls"
          ];
          formatter = {
            command = "ruff";
            args = [
              "format"
              "-"
            ];
          };
          auto-format = true;
        }

        {
          name = "rust";
          language-servers = [
            "rust-analyzer"
            "harper-ls"
          ];
          auto-format = true;
        }

        {
          name = "toml";
          language-servers = [
            "taplo"
            "harper-ls"
          ];
          formatter = {
            command = "taplo";
            args = [
              "format"
              "-"
            ];
          };
          auto-format = true;
        }

        {
          name = "typst";
          language-servers = [
            "tinymist"
            "harper-ls"
          ];
          formatter = {
            command = "typstyle";
          };
          auto-format = true;
        }

        {
          name = "nix";
          formatter = {
            command = "nixfmt";
          };
          auto-format = true;
        }
      ];
    };
  };
}
