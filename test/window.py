"""A small real window for the screen reader test."""
import gi
gi.require_version("Gtk", "3.0")
from gi.repository import Gtk

box = Gtk.MessageDialog(message_type=Gtk.MessageType.INFO, buttons=Gtk.ButtonsType.OK, text="The kettle has finished. Your tea is ready.")
box.set_title("Kanti test")
box.show_all()
box.present()
Gtk.main()
