#include "my_application.h"

#include <gio/gio.h>
#include <unistd.h>
#include <flutter_linux/flutter_linux.h>
#ifdef HAS_WEBKIT
#include <webkit2/webkit2.h>
#endif

#include "flutter/generated_plugin_registrant.h"

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
  GtkWindow* main_window;
  bool is_hidden_to_tray;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

static void toggle_main_window_tray(MyApplication* app) {
  if (!app || !GTK_IS_WINDOW(app->main_window)) return;
  GtkWindow* win = app->main_window;
  if (!app->is_hidden_to_tray && gtk_widget_get_visible(GTK_WIDGET(win))) {
    app->is_hidden_to_tray = true;
    gtk_window_set_skip_taskbar_hint(win, TRUE);
    gtk_window_set_skip_pager_hint(win, TRUE);
    gtk_widget_hide(GTK_WIDGET(win));
  } else {
    app->is_hidden_to_tray = false;
    gtk_window_set_skip_taskbar_hint(win, FALSE);
    gtk_window_set_skip_pager_hint(win, FALSE);
    gtk_widget_show_all(GTK_WIDGET(win));
    gtk_window_deiconify(win);
    gtk_window_present_with_time(win, GDK_CURRENT_TIME);
  }
}

static gchar* get_nanleaf_exec_command() {
  const char* appimage = g_getenv("APPIMAGE");
  if (appimage && appimage[0] != '\0') {
    return g_strdup_printf("\"%s\" --toggle-tray", appimage);
  }
  char buf[4096] = {0};
  ssize_t len = readlink("/proc/self/exe", buf, sizeof(buf) - 1);
  if (len > 0) {
    buf[len] = '\0';
    return g_strdup_printf("\"%s\" --toggle-tray", buf);
  }
  return g_strdup("nanleaf --toggle-tray");
}

static void set_desktop_tray_shortcut(bool enable) {
  GSettingsSchemaSource* source = g_settings_schema_source_get_default();
  if (!source) return;

  const char* base_id = "org.gnome.settings-daemon.plugins.media-keys";
  const char* custom_id =
      "org.gnome.settings-daemon.plugins.media-keys.custom-keybinding";
  const char* item_path =
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/nanleaf-tray/";

  g_autoptr(GSettingsSchema) base_schema =
      g_settings_schema_source_lookup(source, base_id, TRUE);
  g_autoptr(GSettingsSchema) custom_schema =
      g_settings_schema_source_lookup(source, custom_id, TRUE);
  if (!base_schema || !custom_schema) return;

  g_autoptr(GSettings) media_keys = g_settings_new(base_id);
  g_auto(GStrv) current = g_settings_get_strv(media_keys, "custom-keybindings");

  g_autoptr(GPtrArray) updated = g_ptr_array_new();
  bool found = false;
  for (int i = 0; current && current[i] != nullptr; ++i) {
    if (g_strcmp0(current[i], item_path) == 0) {
      found = true;
      if (enable) g_ptr_array_add(updated, current[i]);
    } else {
      g_ptr_array_add(updated, current[i]);
    }
  }
  if (enable && !found) {
    g_ptr_array_add(updated, const_cast<char*>(item_path));
  }
  g_ptr_array_add(updated, nullptr);

  g_settings_set_strv(media_keys, "custom-keybindings",
                      reinterpret_cast<const gchar* const*>(updated->pdata));

  g_autoptr(GSettings) binding_settings =
      g_settings_new_with_path(custom_id, item_path);
  if (enable) {
    g_autofree gchar* cmd = get_nanleaf_exec_command();
    g_settings_set_string(binding_settings, "name", "NanLeaf Tray");
    g_settings_set_string(binding_settings, "command", cmd);
    g_settings_set_string(binding_settings, "binding", "<Super>F11");
  } else {
    g_settings_reset(binding_settings, "name");
    g_settings_reset(binding_settings, "command");
    g_settings_reset(binding_settings, "binding");
  }
  g_settings_sync();
}

// Called when first Flutter frame received.
static void first_frame_cb(MyApplication* self, FlView* view) {
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}


#ifdef HAS_WEBKIT
static void on_player_window_destroy(GtkWidget* w, gpointer user_data) {
  GtkWindow* mw = GTK_WINDOW(user_data);
  if (GTK_IS_WINDOW(mw)) {
    g_object_set_data(G_OBJECT(mw), "nanleaf_player_win", nullptr);
  }
}

static void on_player_fs_message(WebKitUserContentManager* manager,
                                 WebKitJavascriptResult* js_result,
                                 gpointer user_data) {
  GtkWindow* win = GTK_WINDOW(user_data);
  if (!GTK_IS_WINDOW(win)) return;
  gboolean is_fs = GPOINTER_TO_INT(g_object_get_data(G_OBJECT(win), "is_fs"));
  if (is_fs) {
    gtk_window_unfullscreen(win);
    g_object_set_data(G_OBJECT(win), "is_fs", GINT_TO_POINTER(0));
  } else {
    gtk_window_fullscreen(win);
    g_object_set_data(G_OBJECT(win), "is_fs", GINT_TO_POINTER(1));
  }
}

static gboolean on_player_bar_press(GtkWidget* w, GdkEventButton* ev,
                                    gpointer data) {
  if (ev->button == 1) {
    gtk_window_begin_move_drag(GTK_WINDOW(data), ev->button,
                               (gint)ev->x_root, (gint)ev->y_root,
                               ev->time);
    return TRUE;
  }
  return FALSE;
}

static void on_player_pin_toggle(GtkToggleButton* btn, gpointer data) {
  GtkWindow* win = GTK_WINDOW(data);
  gboolean active = gtk_toggle_button_get_active(btn);
  gtk_window_set_keep_above(win, active);
}


static void open_nanleaf_video_window(GtkWindow* main_win, const gchar* url,
                                      const gchar* title) {
  if (g_str_has_prefix(url, "file://")) {
    g_autofree gchar* quoted = g_shell_quote(url);
    g_autofree gchar* cmd =
        g_strdup_printf("xdg-open %s >/dev/null 2>&1 &", quoted);
    int res = system(cmd);
    (void)res;
    return;
  }

  const gchar* raw_title = title && *title ? title : "Видео";
  const gchar* clean_title = g_str_has_prefix(raw_title, "NanLeaf — ")
                                 ? raw_title + strlen("NanLeaf — ")
                                 : raw_title;
  g_autofree gchar* badge_text = g_strdup_printf("●  %s", clean_title);

  GtkWidget* existing =
      GTK_WIDGET(g_object_get_data(G_OBJECT(main_win), "nanleaf_player_win"));
  if (existing && GTK_IS_WINDOW(existing)) {
    WebKitWebView* wv = WEBKIT_WEB_VIEW(
        g_object_get_data(G_OBJECT(existing), "nanleaf_player_wv"));
    GtkLabel* lbl =
        GTK_LABEL(g_object_get_data(G_OBJECT(existing), "nanleaf_player_lbl"));
    gtk_window_set_title(GTK_WINDOW(existing), clean_title);
    if (lbl) gtk_label_set_text(lbl, badge_text);
    if (wv) webkit_web_view_load_uri(wv, url);
    gtk_window_present(GTK_WINDOW(existing));
    return;
  }

  GtkWidget* player_win = gtk_window_new(GTK_WINDOW_TOPLEVEL);
  gtk_window_set_title(GTK_WINDOW(player_win), clean_title);
  gtk_window_set_default_size(GTK_WINDOW(player_win), 820, 482);
  gtk_window_set_decorated(GTK_WINDOW(player_win), FALSE);

  GtkCssProvider* css = gtk_css_provider_new();
  gtk_css_provider_load_from_data(
      css,
      "#nanleaf-bar { background-color: #131916; border-bottom: 1px solid rgba(110, 231, 183, 0.14); }"
      "#nanleaf-title { color: #b7c9be; font-size: 12.5px; font-weight: 500; letter-spacing: 0.3px; }"
      "#nanleaf-pin { color: #8fa396; background: transparent; border: none; border-radius: 7px; padding: 0 9px; margin: 4px 2px; font-size: 12px; }"
      "#nanleaf-pin:hover { color: #ffffff; background-color: rgba(255, 255, 255, 0.08); }"
      "#nanleaf-pin:checked { color: #6ee7b7; background-color: rgba(110, 231, 183, 0.18); }"
      "#nanleaf-close { color: #8fa396; background: transparent; border: none; border-radius: 7px; padding: 0 11px; margin: 4px 6px 4px 2px; font-size: 13px; }"
      "#nanleaf-close:hover { color: #ffffff; background-color: rgba(239, 68, 68, 0.28); }",
      -1, nullptr);
  gtk_style_context_add_provider_for_screen(
      gdk_screen_get_default(), GTK_STYLE_PROVIDER(css),
      GTK_STYLE_PROVIDER_PRIORITY_APPLICATION);
  g_object_unref(css);

  GtkWidget* overlay = gtk_overlay_new();
  gtk_container_add(GTK_CONTAINER(player_win), overlay);

  WebKitUserContentManager* ucm = webkit_user_content_manager_new();
  webkit_user_content_manager_register_script_message_handler(ucm, "nanleafFs");
  g_signal_connect(ucm, "script-message-received::nanleafFs",
                   G_CALLBACK(on_player_fs_message), player_win);

  WebKitUserScript* fs_bridge = webkit_user_script_new(
      "window.toggleFs = () => {"
      "  if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.nanleafFs) {"
      "    window.webkit.messageHandlers.nanleafFs.postMessage('toggle');"
      "  }"
      "  return Promise.resolve();"
      "};"
      "Element.prototype.requestFullscreen = window.toggleFs;"
      "Element.prototype.webkitRequestFullscreen = window.toggleFs;"
      "Document.prototype.exitFullscreen = window.toggleFs;"
      "Document.prototype.webkitExitFullscreen = window.toggleFs;",
      WEBKIT_USER_CONTENT_INJECT_ALL_FRAMES,
      WEBKIT_USER_SCRIPT_INJECT_AT_DOCUMENT_START,
      nullptr, nullptr);
  webkit_user_content_manager_add_script(ucm, fs_bridge);
  webkit_user_script_unref(fs_bridge);

  WebKitWebView* web_view =
      WEBKIT_WEB_VIEW(webkit_web_view_new_with_user_content_manager(ucm));
  WebKitSettings* wk_settings = webkit_web_view_get_settings(web_view);
  webkit_settings_set_enable_javascript(wk_settings, TRUE);
  webkit_settings_set_enable_media_stream(wk_settings, TRUE);
  webkit_settings_set_media_playback_requires_user_gesture(wk_settings, FALSE);

  gtk_container_add(GTK_CONTAINER(overlay), GTK_WIDGET(web_view));

  GtkWidget* bar = gtk_event_box_new();
  gtk_widget_set_name(bar, "nanleaf-bar");
  gtk_widget_set_halign(bar, GTK_ALIGN_END);
  gtk_widget_set_valign(bar, GTK_ALIGN_START);
  gtk_widget_set_margin_top(bar, 8);
  gtk_widget_set_margin_end(bar, 8);
  gtk_widget_set_opacity(bar, 0.72);
  gtk_widget_set_no_show_all(bar, TRUE);
  gtk_widget_add_events(bar, GDK_BUTTON_PRESS_MASK);

  GtkWidget* hbox = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 2);
  gtk_container_add(GTK_CONTAINER(bar), hbox);

  GtkWidget* drag_lbl = gtk_label_new("  ⠿  ");
  gtk_widget_set_tooltip_text(drag_lbl, "Перетащить окно");
  gtk_box_pack_start(GTK_BOX(hbox), drag_lbl, FALSE, FALSE, 0);

  GtkWidget* pin_btn = gtk_toggle_button_new_with_label("⌖");
  gtk_widget_set_name(pin_btn, "nanleaf-pin");
  gtk_button_set_relief(GTK_BUTTON(pin_btn), GTK_RELIEF_NONE);
  gtk_widget_set_tooltip_text(pin_btn, "Закрепить поверх всех окон");
  gtk_box_pack_start(GTK_BOX(hbox), pin_btn, FALSE, FALSE, 0);

  GtkWidget* fs_btn = gtk_button_new_with_label("⛶");
  gtk_widget_set_name(fs_btn, "nanleaf-fs");
  gtk_button_set_relief(GTK_BUTTON(fs_btn), GTK_RELIEF_NONE);
  gtk_widget_set_tooltip_text(fs_btn, "На весь экран");
  gtk_box_pack_start(GTK_BOX(hbox), fs_btn, FALSE, FALSE, 0);

  GtkWidget* close_btn = gtk_button_new_with_label("✕");
  gtk_widget_set_name(close_btn, "nanleaf-close");
  gtk_button_set_relief(GTK_BUTTON(close_btn), GTK_RELIEF_NONE);
  gtk_box_pack_start(GTK_BOX(hbox), close_btn, FALSE, FALSE, 0);

  g_signal_connect(pin_btn, "toggled",
                   G_CALLBACK(on_player_pin_toggle), player_win);
  g_signal_connect(
      fs_btn, "clicked",
      G_CALLBACK(+[](GtkWidget*, gpointer data) {
        GtkWidget* win = GTK_WIDGET(data);
        GdkWindow* gdk_win = gtk_widget_get_window(win);
        const bool is_fs =
            gdk_win &&
            (gdk_window_get_state(gdk_win) & GDK_WINDOW_STATE_FULLSCREEN) != 0;
        if (is_fs) {
          gtk_window_unfullscreen(GTK_WINDOW(win));
        } else {
          gtk_window_fullscreen(GTK_WINDOW(win));
        }
      }),
      player_win);
  g_signal_connect_swapped(close_btn, "clicked",
                           G_CALLBACK(gtk_widget_destroy), player_win);
  g_signal_connect(bar, "button-press-event",
                   G_CALLBACK(on_player_bar_press), player_win);

  gtk_overlay_add_overlay(GTK_OVERLAY(overlay), bar);
  gtk_widget_show(hbox);
  gtk_widget_show(drag_lbl);
  gtk_widget_show(pin_btn);
  gtk_widget_show(fs_btn);
  gtk_widget_show(close_btn);
  gtk_widget_hide(bar);

  gtk_widget_add_events(
      GTK_WIDGET(web_view),
      GDK_ENTER_NOTIFY_MASK | GDK_LEAVE_NOTIFY_MASK | GDK_POINTER_MOTION_MASK);
  g_signal_connect(
      web_view, "motion-notify-event",
      G_CALLBACK(+[](GtkWidget* w, GdkEventMotion*, gpointer data) -> gboolean {
        GtkWidget* win = gtk_widget_get_toplevel(w);
        GdkWindow* gdk_win = gtk_widget_get_window(win);
        const bool is_fs =
            gdk_win &&
            (gdk_window_get_state(gdk_win) & GDK_WINDOW_STATE_FULLSCREEN) != 0;
        if (!is_fs) {
          gtk_widget_show(GTK_WIDGET(data));
        }
        return FALSE;
      }),
      bar);
  g_signal_connect(
      player_win, "leave-notify-event",
      G_CALLBACK(+[](GtkWidget*, GdkEventCrossing* ev, gpointer data) -> gboolean {
        if (ev->detail != GDK_NOTIFY_INFERIOR) {
          gtk_widget_hide(GTK_WIDGET(data));
        }
        return FALSE;
      }),
      bar);
  g_signal_connect(
      player_win, "window-state-event",
      G_CALLBACK(+[](GtkWidget*, GdkEventWindowState* ev, gpointer data) -> gboolean {
        if ((ev->new_window_state & GDK_WINDOW_STATE_FULLSCREEN) != 0) {
          gtk_widget_hide(GTK_WIDGET(data));
        }
        return FALSE;
      }),
      bar);

  g_object_set_data(G_OBJECT(player_win), "nanleaf_player_wv", web_view);
  g_object_set_data(G_OBJECT(player_win), "nanleaf_player_bar", bar);
  g_object_set_data(G_OBJECT(main_win), "nanleaf_player_win", player_win);

  g_signal_connect(player_win, "destroy",
                   G_CALLBACK(on_player_window_destroy), main_win);

  webkit_web_view_load_uri(web_view, url);
  gtk_widget_show_all(player_win);
}

#endif



// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);
  if (GTK_IS_WINDOW(self->main_window)) {
    gtk_window_set_skip_taskbar_hint(self->main_window, FALSE);
    gtk_window_set_skip_pager_hint(self->main_window, FALSE);
    gtk_widget_show(GTK_WIDGET(self->main_window));
    gtk_window_present(self->main_window);
    return;
  }
  g_application_hold(application);
  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
  self->main_window = window;
  gtk_window_set_default_size(window, 1280, 720);
  GdkGeometry hints;
  hints.min_width = 440;
  hints.min_height = 480;
  gtk_window_set_geometry_hints(window, nullptr, &hints, GDK_HINT_MIN_SIZE);

  gtk_window_set_title(window, "NanLeaf");
  gtk_window_set_decorated(window, FALSE);
  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  GdkRGBA background_color;
  gdk_rgba_parse(&background_color, "#000000");
  fl_view_set_background_color(view, &background_color);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  g_autoptr(FlMethodChannel) window_channel = fl_method_channel_new(
      fl_engine_get_binary_messenger(fl_view_get_engine(view)),
      "nan_leaf/window",
      FL_METHOD_CODEC(codec));

  fl_method_channel_set_method_call_handler(
      window_channel,
      [](FlMethodChannel* channel, FlMethodCall* method_call, gpointer user_data) {
        GtkWindow* win = GTK_WINDOW(user_data);
        const gchar* method = fl_method_call_get_name(method_call);

        if (g_strcmp0(method, "startDrag") == 0) {
          GdkDisplay* display = gtk_widget_get_display(GTK_WIDGET(win));
          GdkSeat* seat = gdk_display_get_default_seat(display);
          GdkDevice* pointer = gdk_seat_get_pointer(seat);
          gint x = 0, y = 0;
          gdk_device_get_position(pointer, nullptr, &x, &y);
          gtk_window_begin_move_drag(win, 1, x, y, GDK_CURRENT_TIME);
        } else if (g_strcmp0(method, "startResize") == 0) {
          FlValue* args = fl_method_call_get_args(method_call);
          const gchar* edge_str =
              (args && fl_value_get_type(args) == FL_VALUE_TYPE_STRING)
                  ? fl_value_get_string(args)
                  : "bottomRight";
          GdkWindowEdge edge = GDK_WINDOW_EDGE_SOUTH_EAST;
          if (g_strcmp0(edge_str, "topLeft") == 0) edge = GDK_WINDOW_EDGE_NORTH_WEST;
          else if (g_strcmp0(edge_str, "top") == 0) edge = GDK_WINDOW_EDGE_NORTH;
          else if (g_strcmp0(edge_str, "topRight") == 0) edge = GDK_WINDOW_EDGE_NORTH_EAST;
          else if (g_strcmp0(edge_str, "left") == 0) edge = GDK_WINDOW_EDGE_WEST;
          else if (g_strcmp0(edge_str, "right") == 0) edge = GDK_WINDOW_EDGE_EAST;
          else if (g_strcmp0(edge_str, "bottomLeft") == 0) edge = GDK_WINDOW_EDGE_SOUTH_WEST;
          else if (g_strcmp0(edge_str, "bottom") == 0) edge = GDK_WINDOW_EDGE_SOUTH;


          GdkDisplay* display = gtk_widget_get_display(GTK_WIDGET(win));
          GdkSeat* seat = gdk_display_get_default_seat(display);
          GdkDevice* pointer = gdk_seat_get_pointer(seat);
          gint x = 0, y = 0;
          gdk_device_get_position(pointer, nullptr, &x, &y);
          gtk_window_begin_resize_drag(win, edge, 1, x, y, GDK_CURRENT_TIME);
        } else if (g_strcmp0(method, "minimize") == 0) {
          gtk_window_iconify(win);
        } else if (g_strcmp0(method, "toggleMaximize") == 0) {
          if (gtk_window_is_maximized(win)) {
            gtk_window_unmaximize(win);
          } else {
            gtk_window_maximize(win);
          }

        } else if (g_strcmp0(method, "close") == 0) {
          g_application_quit(G_APPLICATION(gtk_window_get_application(win)));
        } else if (g_strcmp0(method, "startResize") == 0) {
          FlValue* args = fl_method_call_get_args(method_call);
          const gchar* edge_str = fl_value_get_string(args);
          GdkWindowEdge edge = GDK_WINDOW_EDGE_SOUTH_EAST;
          if (g_strcmp0(edge_str, "left") == 0) edge = GDK_WINDOW_EDGE_WEST;
          else if (g_strcmp0(edge_str, "right") == 0) edge = GDK_WINDOW_EDGE_EAST;
          else if (g_strcmp0(edge_str, "top") == 0) edge = GDK_WINDOW_EDGE_NORTH;
          else if (g_strcmp0(edge_str, "bottom") == 0) edge = GDK_WINDOW_EDGE_SOUTH;
          else if (g_strcmp0(edge_str, "topLeft") == 0) edge = GDK_WINDOW_EDGE_NORTH_WEST;
          else if (g_strcmp0(edge_str, "topRight") == 0) edge = GDK_WINDOW_EDGE_NORTH_EAST;
          else if (g_strcmp0(edge_str, "bottomLeft") == 0) edge = GDK_WINDOW_EDGE_SOUTH_WEST;

          GdkDisplay* display = gtk_widget_get_display(GTK_WIDGET(win));
          GdkSeat* seat = gdk_display_get_default_seat(display);
          GdkDevice* pointer = gdk_seat_get_pointer(seat);
          gint x = 0, y = 0;
          gdk_device_get_position(pointer, nullptr, &x, &y);
          gtk_window_begin_resize_drag(win, edge, 1, x, y, GDK_CURRENT_TIME);
        } else if (g_strcmp0(method, "setSize") == 0) {
          FlValue* args = fl_method_call_get_args(method_call);
          int w = fl_value_get_int(fl_value_get_list_value(args, 0));
          int h = fl_value_get_int(fl_value_get_list_value(args, 1));
          if (gtk_window_is_maximized(win)) {
            gtk_window_unmaximize(win);
          }
          gtk_window_resize(win, w, h);
        } else if (g_strcmp0(method, "maximize") == 0) {
          gtk_window_maximize(win);
        } else if (g_strcmp0(method, "hideToTray") == 0) {
          MyApplication* app =
              MY_APPLICATION(gtk_window_get_application(win));
          if (app) app->is_hidden_to_tray = true;
          gtk_window_set_skip_taskbar_hint(win, TRUE);
          gtk_window_set_skip_pager_hint(win, TRUE);
          gtk_widget_hide(GTK_WIDGET(win));
        } else if (g_strcmp0(method, "setGlobalTrayHotkey") == 0) {
          FlValue* args = fl_method_call_get_args(method_call);
          FlValue* en_val =
              args ? fl_value_lookup_string(args, "enabled") : nullptr;
          bool enabled = en_val && fl_value_get_bool(en_val);
          set_desktop_tray_shortcut(enabled);

        } else if (g_strcmp0(method, "showVideo") == 0) {
          FlValue* args = fl_method_call_get_args(method_call);
          const gchar* url =
              fl_value_get_string(fl_value_lookup_string(args, "url"));
          FlValue* title_val = fl_value_lookup_string(args, "title");
          const gchar* title =
              title_val ? fl_value_get_string(title_val) : "NanLeaf — Плеер";
          FlValue* in_app_val = fl_value_lookup_string(args, "inApp");
          bool in_app = in_app_val && fl_value_get_bool(in_app_val);
#ifdef HAS_WEBKIT
          if (in_app) {
            open_nanleaf_video_window(win, url, title);
          } else {
            g_autofree gchar* quoted = g_shell_quote(url);
            g_autofree gchar* cmd =
                g_strdup_printf("xdg-open %s >/dev/null 2>&1 &", quoted);
            int res = system(cmd);
            (void)res;
          }
#else
          g_autofree gchar* quoted = g_shell_quote(url);
          g_autofree gchar* cmd =
              g_strdup_printf("xdg-open %s >/dev/null 2>&1 &", quoted);
          int res = system(cmd);
          (void)res;
#endif
        }

        g_autoptr(FlMethodResponse) response =
            FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
        fl_method_call_respond(method_call, response, nullptr);
      },
      window, nullptr);





  G_GNUC_BEGIN_IGNORE_DEPRECATIONS
  const char* leaf_xpm[] = {
      "24 24 3 1",
      "  c None",
      "G c #4CAF50",
      "L c #81C784",
      "                        ",
      "                GGGGGG  ",
      "             GGGGLLLLG  ",
      "           GGGLLLLLLGG  ",
      "         GGGLLLLLLLGG   ",
      "        GGLLLLLLLLGG    ",
      "       GGLLLLLLGLLG     ",
      "      GGLLLLLLGLLG      ",
      "     GGLLLLLLGLLG       ",
      "     GLLLLLLGLLG        ",
      "    GGLLLLLGLLG         ",
      "    GLLLLLLGLLG         ",
      "    GLLLLLGLLG          ",
      "    GLLLLGLLGG          ",
      "    GGLLGLLGG           ",
      "     GGGLLGG            ",
      "     GGGGGG             ",
      "    GG                  ",
      "   GG                   ",
      "  GG                    ",
      "                        ",
      "                        ",
      "                        ",
      "                        "
  };
  GdkPixbuf* leaf_pixbuf = gdk_pixbuf_new_from_xpm_data(leaf_xpm);
  GtkStatusIcon* tray_icon = gtk_status_icon_new_from_pixbuf(leaf_pixbuf);
  g_object_unref(leaf_pixbuf);

  gtk_status_icon_set_tooltip_text(tray_icon, "NanLeaf — Открыть заметки");
  gtk_status_icon_set_visible(tray_icon, TRUE);

  g_signal_connect(
      tray_icon, "activate",
      G_CALLBACK(+[](GtkStatusIcon*, gpointer user_data) {
        GtkWindow* win = GTK_WINDOW(user_data);
        if (gtk_widget_get_visible(GTK_WIDGET(win))) {
          gtk_window_set_skip_taskbar_hint(win, TRUE);
          gtk_window_set_skip_pager_hint(win, TRUE);
          gtk_widget_hide(GTK_WIDGET(win));
        } else {
          gtk_window_set_skip_taskbar_hint(win, FALSE);
          gtk_window_set_skip_pager_hint(win, FALSE);
          gtk_widget_show(GTK_WIDGET(win));
          gtk_window_present(win);
        }
      }),
      window);

  g_signal_connect(
      tray_icon, "popup-menu",
      G_CALLBACK(+[](GtkStatusIcon*, guint button, guint activate_time, gpointer user_data) {
        GtkWindow* win = GTK_WINDOW(user_data);
        GtkWidget* menu = gtk_menu_new();

        GtkWidget* open_item = gtk_menu_item_new_with_label("Открыть NanLeaf");
        g_signal_connect(open_item, "activate",
                         G_CALLBACK(+[](GtkMenuItem*, gpointer w) {
                           GtkWindow* win_ptr = GTK_WINDOW(w);
                           gtk_window_set_skip_taskbar_hint(win_ptr, FALSE);
                           gtk_window_set_skip_pager_hint(win_ptr, FALSE);
                           gtk_widget_show(GTK_WIDGET(win_ptr));
                           gtk_window_present(win_ptr);
                         }),
                         win);

        GtkWidget* quit_item = gtk_menu_item_new_with_label("Выход");
        g_signal_connect(quit_item, "activate",
                         G_CALLBACK(+[](GtkMenuItem*, gpointer w) {
                           g_application_quit(G_APPLICATION(gtk_window_get_application(GTK_WINDOW(w))));
                         }),
                         win);

        gtk_menu_shell_append(GTK_MENU_SHELL(menu), open_item);
        gtk_menu_shell_append(GTK_MENU_SHELL(menu), quit_item);
        gtk_widget_show_all(menu);
        gtk_menu_popup_at_pointer(GTK_MENU(menu), nullptr);
      }),
      window);
  G_GNUC_END_IGNORE_DEPRECATIONS

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  if (g_application_get_is_remote(application)) {
    for (int i = 1; (*arguments)[i] != nullptr; ++i) {
      if (g_strcmp0((*arguments)[i], "--toggle-tray") == 0) {
        g_application_open(application, nullptr, 0, "toggle-tray");
        *exit_status = 0;
        return TRUE;
      }
    }
    g_application_activate(application);
    *exit_status = 0;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return TRUE;
}

static void my_application_open(GApplication* application,
                                GFile**,
                                gint,
                                const gchar* hint) {
  MyApplication* self = MY_APPLICATION(application);
  if (g_strcmp0(hint, "toggle-tray") == 0) {
    toggle_main_window_tray(self);
  } else if (GTK_IS_WINDOW(self->main_window)) {
    self->is_hidden_to_tray = false;
    gtk_window_set_skip_taskbar_hint(self->main_window, FALSE);
    gtk_window_set_skip_pager_hint(self->main_window, FALSE);
    gtk_widget_show(GTK_WIDGET(self->main_window));
    gtk_window_present_with_time(self->main_window, GDK_CURRENT_TIME);
  }
}

// Implements GApplication::startup.
static void my_application_startup(GApplication* application) {
  // Perform any actions required at application startup.
  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
}

// Implements GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}


// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->open = my_application_open;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {
  self->main_window = nullptr;
  self->is_hidden_to_tray = false;
}


MyApplication* my_application_new() {
  // Set the program name to the application ID, which helps various systems
  // like GTK and desktop environments map this running application to its
  // corresponding .desktop file. This ensures better integration by allowing
  // the application to be recognized beyond its binary name.
  g_set_prgname(APPLICATION_ID);

  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                     "application-id", APPLICATION_ID, "flags",
                                     G_APPLICATION_HANDLES_OPEN, nullptr));
}


