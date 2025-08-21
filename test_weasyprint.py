# %%
from jinja2 import Environment, FileSystemLoader
from weasyprint import HTML, CSS
from weasyprint.text.fonts import FontConfiguration

# %%
environment = Environment(loader=FileSystemLoader("templates"))
report = environment.get_template("report.html")

# %%
html = HTML(string=report.render())

# %%
html.write_pdf('report.pdf')