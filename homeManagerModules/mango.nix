{ config, lib, ... }:
{
    options.modules.mango.enable = lib.mkEnableOption "mango";

    config = lib.mkIf config.modules.mango.enable  {
        wayland.windowManager.mango = {
            enable = true;

            extraConfig = ''

                blur=0
                blur_layer=0
                blur_optimized=1
                blur_params_num_passes = 2
                blur_params_radius = 5
                blur_params_noise = 0.02
                blur_params_brightness = 0.9
                blur_params_contrast = 0.9
                blur_params_saturation = 1.2

                shadows = 0
                layer_shadows = 0
                shadow_only_floating = 1
                shadows_size = 10
                shadows_blur = 15
                shadows_position_x = 0
                shadows_position_y = 0
                shadows_color= 0x000000ff

                focus_color=0x7aa2f7ff

                border_radius=0
                no_radius_when_single=0
                focused_opacity=1.0
                unfocused_opacity=1.0

                animations=1
                layer_animations=1
                animation_type_open=slide
                animation_type_close=slide
                animation_fade_in=1
                animation_fade_out=1
                tag_animation_direction=1
                zoom_initial_ratio=0.3
                zoom_end_ratio=0.8
                animation_duration_move=500
                animation_duration_open=400
                animation_duration_tag=350
                animation_duration_close=800
                animation_duration_focus=0
                animation_curve_open=0.46,1.0,0.29,1
                animation_curve_move=0.46,1.0,0.29,1
                animation_curve_tag=0.46,1.0,0.29,1
                animation_curve_close=0.08,0.92,0,1
                animation_curve_focus=0.46,1.0,0.29,1

                scroller_structs=20
                scroller_default_proportion=0.8
                scroller_focus_center=0
                scroller_prefer_center=0
                edge_scroller_pointer_focus=1
                scroller_default_proportion_single=1.0
                scroller_proportion_preset=0.5,0.8,1.0

                new_is_master=1

                hotarea_size=10
                enable_hotarea=1

                no_border_when_single=0
                axis_bind_apply_timeout=100
                focus_on_activate=1
                focus_cross_monitor=0
                focus_cross_tag=0
                enable_floating_snap=0
                snap_distance=30
                cursor_size=24
                drag_tile_to_tile=1

		cursor_hide_on_keypress=1

                repeat_rate=25
                repeat_delay=600
                xkb_rules_layout=us

                disable_trackpad=0
                tap_to_click=1
                tap_and_drag=1
                drag_lock=1
                trackpad_natural_scrolling=0
                swipe_min_threshold=1

                mouse_natural_scrolling=0

                scratchpad_width_ratio=0.8
                scratchpad_height_ratio=0.9

		xkb_rules_options=caps:escape

                bind=SUPER+SHIFT,r,reload_config

                bind=SUPER,space,spawn,wmenu-run -l 10
                bind=SUPER,Return,spawn,foot
                bind=SUPER,f,spawn,firefox

                bind=SUPER,m,quit
                bind=SUPER,q,killclient,

                bind=SUPER,j,focusstack,prev
                bind=SUPER,k,focusstack,next
                bind=SUPER,h,focusdir,left
                bind=SUPER,l,focusdir,right

                bind=SUPER+SHIFT,k,exchange_client,up
                bind=SUPER+SHIFT,j,exchange_client,down
                bind=SUPER+SHIFT,h,exchange_client,left
                bind=SUPER+SHIFT,l,exchange_client,right

                bind=SUPER,g,toggleglobal,
                bind=SUPER,Tab,toggleoverview,
                bind=ALT,backslash,togglefloating,
                bind=ALT,a,togglemaximizescreen,
                bind=ALT,f,togglefullscreen,
                bind=ALT+SHIFT,f,togglefakefullscreen,
                bind=SUPER,i,minimized,
                bind=SUPER,o,toggleoverlay,
                bind=SUPER+SHIFT,I,restore_minimized
                bind=ALT,z,toggle_scratchpad

                bind=ALT,e,set_proportion,1.0
                bind=ALT,x,switch_proportion_preset,

                bind=SUPER,n,switch_layout

                bind=SUPER,Left,viewtoleft,0
                bind=CTRL,Left,viewtoleft_have_client,0
                bind=SUPER,Right,viewtoright,0
                bind=CTRL,Right,viewtoright_have_client,0
                bind=CTRL+SUPER,Left,tagtoleft,0
                bind=CTRL+SUPER,Right,tagtoright,0

                bind=SUPER,1,view,1,0
                bind=SUPER,2,view,2,0
                bind=SUPER,3,view,3,0
                bind=SUPER,4,view,4,0
                bind=SUPER,5,view,5,0
                bind=SUPER,6,view,6,0
                bind=SUPER,7,view,7,0
                bind=SUPER,8,view,8,0
                bind=SUPER,9,view,9,0

                bind=Alt,1,tag,1,0
                bind=Alt,2,tag,2,0
                bind=Alt,3,tag,3,0
                bind=Alt,4,tag,4,0
                bind=Alt,5,tag,5,0
                bind=Alt,6,tag,6,0
                bind=Alt,7,tag,7,0
                bind=Alt,8,tag,8,0
                bind=Alt,9,tag,9,0

                bind=alt+shift,Left,focusmon,left
                bind=alt+shift,Right,focusmon,right
                bind=SUPER+Alt,Left,tagmon,left
                bind=SUPER+Alt,Right,tagmon,right

                bind=ALT+SHIFT,X,incgaps,1
                bind=ALT+SHIFT,Z,incgaps,-1
                bind=ALT+SHIFT,R,togglegaps

                bind=CTRL+SHIFT,Up,movewin,+0,-50
                bind=CTRL+SHIFT,Down,movewin,+0,+50
                bind=CTRL+SHIFT,Left,movewin,-50,+0
                bind=CTRL+SHIFT,Right,movewin,+50,+0

                bind=CTRL+ALT,Up,resizewin,+0,-50
                bind=CTRL+ALT,Down,resizewin,+0,+50
                bind=CTRL+ALT,Left,resizewin,-50,+0
                bind=CTRL+ALT,Right,resizewin,+50,+0

                mousebind=SUPER,btn_left,moveresize,curmove
                mousebind=NONE,btn_middle,togglemaximizescreen,0
                mousebind=SUPER,btn_right,moveresize,curresize


                axisbind=SUPER,UP,viewtoleft_have_client
                axisbind=SUPER,DOWN,viewtoright_have_client



                bind=SUPER,x,setlayout,scroller
                bind=SUPER,v,setlayout,vertical_grid
                bind=SUPER,t,setlayout,tile
                bind=SUPER,c,setlayout,center_tile
                bind=SUPER,d,setlayout,dwindle


                tag_rule=id:*,layout_name:dwindle

				monitor_rule=name:DP-3,width:2560,height:1440,refresh:180
        '';

        autostart_sh = ''
            streambar >/dev/null 2>&1 &
            swaybg -i ~/Downloads/arcueid_moon.png >/dev/null 2>&1 &
        '';
        };
    };
}
            
