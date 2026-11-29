import "theme" as theme;

let font = theme::font;
let icon = theme::icon;
let palette = theme::palette;

export let eggs = #{
    git: #{
		targets: #{
		".gitconfig": "~/.gitconfig",
		},
		templates: [".gitconfig"],
    },
	jj: #{
		targets: #{
		"config.toml": "~/.config/jj/config.toml"
		}
	},
    lazygit: #{
		targets: "~/.config/lazygit/"
    },
    mpd: #{
		targets: "~/.config/mpd/",
    },
    nvim: #{
		targets: "~/.config/nvim/",
    },
	rmpc: #{
		targets: "~/.config/rmpc/",
	},
    tridactyl: #{
		targets: "~/.config/tridactyl",
    },
    wezterm: #{
		targets: "~/.config/wezterm/",
		templates: ["*.lua"],
    },
    yazi: #{
		targets: if SYSTEM.platform == "Windows" { "~/AppData/Roaming/yazi/config/" } else { "~/.config/yazi/" },
    },
    ytdlp: #{
		targets: "~/.config/yt-dlp/",
    },
    zed: #{
		targets: if SYSTEM.platform == "Windows" { "~/AppData/Roaming/Zed/" } else { "~/.config/zed/" },
    },
	zen: #{
		enabled: false,
		targets: "~/.config/zen/*.Default (release)"
	},

    // Linux Explicit
    bash: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		".bash_aliases": "~/.bash_aliases",
		".bash_profile": "~/.bash_profile",
		".bashrc": "~/.bashrc",
		}, 
		templates: [".bash_aliases",".bash_profile",".bashrc"],
    },
    desktop: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"shutdown.desktop": "~/.local/share/applications/shutdown.desktop",
		"shutdown-10-min.desktop": "~/.local/share/applications/shutdown-10-min.desktop",
		"restart.desktop": "~/.local/share/applications/restart.desktop",
		"restart-athena-offensive.desktop": "~/.local/share/applications/restart-athena-offensive.desktop",
		}, 
    },
    dunst: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/dunst",
		templates: ["dunstrc"]
    },
    environment: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/environment.d",
		templates: ["dunstrc"]
    },
    fuzzel: #{
		enabled: SYSTEM.platform == "Linux",
		templates: ["*.ini"]
    },
    icons: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"google-material-power-settings-new.svg": "~/.local/share/icons/google-material-power-settings-new.svg",
		"google-material-restart-alt.svg": "~/.local/share/icons/google-material-restart-alt.svg",
		"google-material-timer-10-alt-1.svg": "~/.local/share/icons/google-material-timer-10-alt-1.svg",
		},
    },
	kanatatray: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/kanata-tray",
	},
	MangoHud: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/MangoHud",
	},
	ncdu: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/ncdu",
	},
    niri: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/niri/",
		templates: ["*.kdl"],
    },
    sway: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"swayidle": "~/.config/swayidle",
		"swaylock": "~/.config/swaylock",
		},
    },
    swayosd: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"style.css": "~/.config/swayosd/style.css",
		"config.toml": "~/.config/swayosd/config.toml",
		},
		templates: ["*.scss"],
    },
    systemd: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"kanata-tray.service": "~/.config/systemd/user/kanata-tray.service",
		"keepassxc.service": "~/.config/systemd/user/keepassxc.service",
		"startup-sound.service": "~/.config/systemd/user/startup-sound.service",
		"swaybg.service": "~/.config/systemd/user/swaybg.service",
		"swayidle.service": "~/.config/systemd/user/swayidle.service",
		"swayosd-server.service": "~/.config/systemd/user/swayosd-server.service",
		},
	},
    tealdeer: #{
		enabled: SYSTEM.platform == "Linux",
		targets: "~/.config/tealdeer",
    },
	vicinae: #{
		enabled: false,
		targets: "~/.config/vicinae",
	},
    waybar: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"style.css": "~/.config/waybar/style.css",
		"config.jsonc": "~/.config/waybar/config.jsonc",
		},
		templates: ["*.scss"]
    },
	xdg: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		"portals.conf": "~/.config/xdg-dekstop-portal/portals.conf",
		},
	},
    zsh: #{
		enabled: SYSTEM.platform == "Linux",
		targets: #{
		".zshenv": "~/.zshenv",
		".zprofile": "~/.zprofile",
		".zshrc": "~/.zshrc",
		}, 
		templates: [".zshenv",".zprofile",".zshrc"],
		main_file: "conf.d"
    },

    // Windows Explicit
    glzr: #{
		enabled: SYSTEM.platform == "Windows",
		targets: "~/.glzr/",
		strategy: "merge",
    },
    komorebi: #{
		enabled: SYSTEM.platform == "Windows",
		targets: #{
		"applications.json": "~/applications.json",
		"komorebi.json": "~/komorebi.json",
		"whkdrc": "~/.config/whkdrc",
		},
		templates: ["application.json","komorebi.json","whkdrc"],
    },
    nushell: #{
		enabled: SYSTEM.platform == "Windows",
		targets: "~/.config/nushell/",
		strategy: "merge",
    },
    yasb: #{
		enabled: SYSTEM.platform == "Windows",
		targets: "~/.config/yasb/",
		strategy: "merge",
    }
};
