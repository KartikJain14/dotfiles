#!/usr/bin/python3
"""Start Nautilus on the first chooser request, after the desktop portal is ready."""
from gi.repository import Gio, GLib

BACKEND = "org.gnome.Nautilus"
SERVICE = "org.omarchy.NautilusChooser"
DESKTOP = "/org/freedesktop/portal/desktop"
CHOOSER = "org.freedesktop.impl.portal.FileChooser"
REQUEST = "org.freedesktop.impl.portal.Request"
XML = """<node>
  <interface name="org.freedesktop.impl.portal.FileChooser">
    <method name="OpenFile">
      <arg type="o" direction="in"/><arg type="s" direction="in"/>
      <arg type="s" direction="in"/><arg type="s" direction="in"/>
      <arg type="a{sv}" direction="in"/>
      <arg type="u" direction="out"/><arg type="a{sv}" direction="out"/>
    </method>
    <method name="SaveFile">
      <arg type="o" direction="in"/><arg type="s" direction="in"/>
      <arg type="s" direction="in"/><arg type="s" direction="in"/>
      <arg type="a{sv}" direction="in"/>
      <arg type="u" direction="out"/><arg type="a{sv}" direction="out"/>
    </method>
    <method name="SaveFiles">
      <arg type="o" direction="in"/><arg type="s" direction="in"/>
      <arg type="s" direction="in"/><arg type="s" direction="in"/>
      <arg type="a{sv}" direction="in"/>
      <arg type="u" direction="out"/><arg type="a{sv}" direction="out"/>
    </method>
  </interface>
  <interface name="org.freedesktop.impl.portal.Request"><method name="Close"/></interface>
</node>"""
node = Gio.DBusNodeInfo.new_for_xml(XML)
bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
loop = GLib.MainLoop()


def forward(connection, sender, path, interface, method, params, invocation):
    registration = None
    if interface == CHOOSER:
        handle = params.get_child_value(0).get_string()
        registration = connection.register_object(handle, node.lookup_interface(REQUEST), forward, None, None)

    def done(conn, result):
        try:
            invocation.return_value(conn.call_finish(result))
        except GLib.Error as error:
            invocation.return_gerror(error)
        finally:
            if registration:
                conn.unregister_object(registration)

    connection.call(BACKEND, path, interface, method, params, None,
                    Gio.DBusCallFlags.NONE, 2147483647, None, done)


bus.register_object(DESKTOP, node.lookup_interface(CHOOSER), forward, None, None)
Gio.bus_own_name_on_connection(bus, SERVICE, Gio.BusNameOwnerFlags.NONE, None, lambda *_: loop.quit())
loop.run()
