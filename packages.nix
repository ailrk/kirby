# common packages
{ pkgs, inputs, ... }:
[
  # cli tools
  pkgs.rsync
  pkgs.eza
  pkgs.sd
  pkgs.pv
  pkgs.ripgrep
  pkgs.fd
  pkgs.choose
  pkgs.bat
  pkgs.fzf
  pkgs.jq
  pkgs.yq
  pkgs.just
  pkgs.direnv
  pkgs.expect
  pkgs.killall
  pkgs.concurrently
  pkgs.tldr
  pkgs.htop
  pkgs.btop
  pkgs.lsof
  pkgs.acpi
  pkgs.fio
  pkgs.bcc
  pkgs.bandwhich
  pkgs.ntp
  pkgs.systemctl-tui
  pkgs.inetutils
  pkgs.socat
  pkgs.sshfs
  pkgs.openssl
  pkgs.w3m
  pkgs.gnupg
  pkgs.pinentry-curses
  pkgs.git-crypt
  pkgs.sops
  pkgs.age
  pkgs.ssh-to-age
  pkgs.p7zip
  pkgs.unar
  pkgs.pandoc
  pkgs.graphviz
  pkgs.graph-easy
  pkgs.imagemagick
  pkgs.chafa
  pkgs.libsixel
  pkgs.lsix
  pkgs.ncmpcpp
  pkgs.gum
  pkgs.glow
  pkgs.skate
  pkgs.nap
  pkgs.slides
  pkgs.confetty
  pkgs.regex-tui

  # dev
  pkgs.gcc
  pkgs.binutils
  pkgs.lld
  pkgs.nasm
  pkgs.gnumake
  pkgs.cmake
  pkgs.bear
  pkgs.gnupatch
  pkgs.clang-tools
  pkgs.tree-sitter
  pkgs.tokei
  pkgs.minisat
  pkgs.gdb
  pkgs.cgdb
  pkgs.valgrind
  pkgs.binsider
  pkgs.scanmem
  pkgs.nodejs
  pkgs.lua
  pkgs.microhs
  pkgs.lua-language-server
  pkgs.bash-language-server
  pkgs.typescript-language-server
  pkgs.pyright
  pkgs.awscli
  pkgs.opentofu
  pkgs.qemu
  pkgs.claude-code
  pkgs.antigravity-cli
  pkgs.pi-coding-agent
  pkgs.github-copilot-cli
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

  # nix
  pkgs.any-nix-shell
  pkgs.nixfmt
  pkgs.nixd
  pkgs.nix-du
  pkgs.nix-tree
  pkgs.nix-visualize
  pkgs.nix-diff
  pkgs.nix-index
  pkgs.nix-inspect
  pkgs.nvd

  # fonts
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

  # desktop
  pkgs.xterm
  pkgs.xset
  pkgs.xinput
  pkgs.xdotool
  pkgs.xtitle
  pkgs.xdo
  pkgs.xclip
  pkgs.scrot
  pkgs.xscreenruler
  pkgs.brightnessctl
  pkgs.cage
  pkgs.foot
  pkgs.swaybg
  pkgs.mpvpaper
  pkgs.wlr-randr
  pkgs.wf-recorder
  pkgs.grim
  pkgs.slurp
  pkgs.kooha
  pkgs.pinta
  pkgs.nautilus
  pkgs.xournalpp
  pkgs.mupdf
  pkgs.zathura
  pkgs.blueman
  pkgs.font-manager
  pkgs.ibus
  pkgs.ibus-engines.pinyin
  pkgs.qt5.qttools

  # mine
  (inputs.nixon.packages.${pkgs.system}.default)
  (inputs.gyt.packages.${pkgs.system}.default)
  (inputs.lopan.packages.${pkgs.system}.default)
]
