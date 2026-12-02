''
  output "DP-2" {
      mode "2560x1440@239.970"
      position x=0 y=0
      transform "90"
  }

  output "DP-1" {
      mode "3440x1440@279.962"
      position x=1440 y=0
      focus-at-startup

      layout {
          default-column-width { proportion 0.5; }
      }
  }
''
