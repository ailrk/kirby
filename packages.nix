# common packages
{ pkgs, inputs, ... }:
[
  pkgs.binutils
  # tools
  pkgs.git-crypt
  pkgs.gnupg
  pkgs.lsof
  pkgs.tldr
  pkgs.w3m
  pkgs.sshfs
  pkgs.fio
  pkgs.acpi
  pkgs.ncmpcpp
  pkgs.qemu
  pkgs.direnv
  pkgs.sops
  pkgs.age
  pkgs.graphviz
  pkgs.ssh-to-age
  pkgs.pandoc
  pkgs.gnupatch
  pkgs.xterm
  pkgs.imagemagick
  pkgs.ntp
  pkgs.bandwhich
  pkgs.binsider
  pkgs.openssl
  pkgs.yq
  pkgs.jq
  pkgs.bcc
  pkgs.gum
  pkgs.glow
  pkgs.skate
  pkgs.nap
  pkgs.slides
  pkgs.chafa
  pkgs.graph-easy
  pkgs.confetty
  pkgs.p7zip
  pkgs.github-copilot-cli
  pkgs.unar
  pkgs.tokei
  pkgs.scanmem
  pkgs.minisat
  pkgs.concurrently

  # new core
  pkgs.rsync
  pkgs.eza
  pkgs.sd
  pkgs.pv
  pkgs.htop
  pkgs.inetutils
  pkgs.ripgrep
  pkgs.btop
  pkgs.killall
  pkgs.expect
  pkgs.fd
  pkgs.choose
  pkgs.bat
  pkgs.fzf
  pkgs.just

  # tui
  pkgs.regex-tui
  pkgs.systemctl-tui
  pkgs.nix-inspect
  pkgs.cgdb

  # nix
  pkgs.any-nix-shell
  pkgs.nixfmt

  # apps
  pkgs.awscli
  pkgs.opentofu
  pkgs.litellm
  pkgs.bottles
  pkgs.tree-sitter
  pkgs.claude-code
  pkgs.antigravity-cli

  # langs
  pkgs.valgrind
  pkgs.gnumake
  pkgs.nixd
  pkgs.bash-language-server
  pkgs.typescript-language-server
  pkgs.cmake
  pkgs.nodejs
  pkgs.gcc
  pkgs.clang-tools
  pkgs.gdb
  pkgs.lld
  pkgs.bear
  pkgs.nasm
  pkgs.lua
  pkgs.lua-language-server
  pkgs.microhs
  pkgs.pyright
  (inputs.raddbg.legacyPackages.${pkgs.system}.raddebugger)

  # python deps
  (let
    python = pkgs.python312.override {
      packageOverrides = final: prev: {
      };
    };
  in
  python.withPackages (ps: [
    ps.ipython
    ps.pygls
    ps.jieba
  ]))

  # font
  pkgs.fira-code
  pkgs.paratype-pt-mono
  pkgs.apl386
  pkgs.crimson-pro
  pkgs.noto-fonts-cjk-sans
  pkgs.noto-fonts-cjk-serif
  pkgs.noto-fonts
  pkgs.noto-fonts-color-emoji
  pkgs.font-awesome
  pkgs.terminus_font_ttf
  pkgs.wqy_microhei
  pkgs.liberation_ttf_v1
  pkgs.ultimate-oldschool-pc-font-pack
  pkgs.zpix-pixel-font
  pkgs.corefonts

  # nix
  pkgs.nix-tree
  pkgs.nix-visualize
  pkgs.nix-diff
  pkgs.nvd
  pkgs.nix-index

  # X
  pkgs.xset
  pkgs.xinput
  pkgs.brightnessctl
  pkgs.xdotool
  pkgs.xtitle
  pkgs.xdo
  pkgs.pinentry-curses
  pkgs.xclip
  pkgs.scrot
  pkgs.xscreenruler

  # wayland
  pkgs.cage
  pkgs.foot
  pkgs.swaybg
  pkgs.mpvpaper
  pkgs.wlr-randr
  pkgs.wf-recorder
  pkgs.grim
  pkgs.slurp
  pkgs.kooha

  pkgs.libsixel
  pkgs.lsix
  pkgs.imagemagick

  pkgs.pinta
  pkgs.ibus
  pkgs.ibus-engines.pinyin
  pkgs.nautilus
  pkgs.qt5.qttools
  pkgs.xournalpp
  pkgs.blueman
  pkgs.mupdf
  pkgs.zathura
  pkgs.font-manager

  # Mine
  (inputs.nixon.packages.${pkgs.system}.default)
]
