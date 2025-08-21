from nicegui import ui

def menu() -> None:
    ui.link('Home', '/').classes(replace='text-black')
    ui.link('NiceGUI Examples', '/example/').classes(replace='text-black')

