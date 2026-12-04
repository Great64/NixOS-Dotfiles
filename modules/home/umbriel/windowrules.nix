[
  # --- Umbriel/noctalia defaults, kept for shell integration ---
  { blur = true; }

  {
    match.app_id = "^dev.noctalia.Noctalia$";
    default_floating = true;
    default_floating_size_px = { width = 1020; height = 900; };
  }

  {
    match.app_id = "^dev.noctalia.UmbrielSharePicker$";
    default_floating = true;
    default_floating_size_px = { width = 800; height = 600; };
  }

  {
    match.title = "^(Picture-in-Picture|Picture in picture)$";
    default_floating = true;
    default_maximize = false;
    default_position = { x = 20; y = 20; anchor = "bottom_right"; };
  }

  {
    match.title = "^notificationtoasts_.+_desktop";
    default_position = { x = 0; y = 0; anchor = "bottom_right"; };
    default_focused = false;
    default_pinned = true;
  }

  # --- carried over from niri ---
  {
    match.app_id = "^satty$";
    default_floating = true;
  }

  # Spotify — DP-1 fullscreen
  {
    match.app_id = "^spotify$";
    default_output = "DP-1";
    default_fullscreen = true;
  }

  # Legcord — DP-3 left half
  {
    match.app_id = "^legcord$";
    default_output = "DP-3";
    default_scrolling_extent = 0.5;
  }

  # TeamSpeak — DP-3 right half
  {
    match.app_id = "^TeamSpeak$";
    default_output = "DP-3";
    default_scrolling_extent = 0.5;
  }

  # LibreWolf — DP-2 fullscreen
  {
    match.app_id = "^librewolf$";
    default_output = "DP-2";
    default_fullscreen = true;
  }

  # Steam — DP-1 fullscreen (ultrawide)
  {
    match.app_id = "^steam$";
    default_output = "DP-1";
    default_fullscreen = true;
  }

  # Waydroid — DP-1 maximized
  {
    match.app_id = "^Waydroid$";
    default_output = "DP-1";
    default_maximize = true;
  }

  # Steam games (Proton app-ids) — DP-1 fullscreen
  {
    match.app_id = "^steam_app_";
    default_output = "DP-1";
    default_fullscreen = true;
  }

  # Scratchpad terminal
  {
    match.app_id = "^scratchpad-term$";
    default_scratchpad = "term";
  }

  # HDR + VRR for games only
  {
    match.content_type = "game";
    hdr = "auto";
    vrr = "fullscreen";
  }
]
