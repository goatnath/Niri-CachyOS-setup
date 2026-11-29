// Enable custom userChrome.css

user_pref("network.captive-portal-service.enabled", true);

// Restore appearance preferences from before the UI experiment.
user_pref("zen.tabs.vertical.right-side", false);
user_pref("zen.view.compact.enable-at-startup", true);
user_pref("zen.view.sidebar-expanded", true);
user_pref("zen.view.use-single-toolbar", true);
user_pref("zen.widget.linux.transparency", false);
user_pref("browser.tabs.allow_transparent_browser", false);
user_pref("widget.transparent-windows", true);
user_pref("devtools.chrome.enabled", true);
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
