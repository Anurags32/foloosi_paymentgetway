//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <foloosi_plugins/foloosi_plugins_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) foloosi_plugins_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "FoloosiPluginsPlugin");
  foloosi_plugins_plugin_register_with_registrar(foloosi_plugins_registrar);
}
