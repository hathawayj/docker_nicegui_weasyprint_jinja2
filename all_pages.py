from nicegui import ui
from pages.echart_page import page_echart
from pages.example_stuff import example_stuff

def create() -> None:
    ui.page('/page_echart/')(page_echart)
    ui.page('/example/')(example_stuff)

if __name__ == '__main__':
    create()