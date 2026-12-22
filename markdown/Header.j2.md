{# The head of README.md. RenderCV reads this file in place of its own Header.j2.md, because the
   folder markdown/ is next to resume.yaml. It differs from the template of RenderCV in 2 places:
   the title and the link to the PDF of the latest release. The title is one line: the short name
   of the owner, then the headline. The PDF keeps the full name of resume.yaml. #}
# Dan Petty{% if cv.headline %} - {{ cv.headline }}{% endif %}


{% if cv.phone %}
- Phone: {{cv.phone|replace("tel:", "")|replace("-"," ")}}
{% endif %}
{% if cv.email %}
- Email: [{{cv.email}}](mailto:{{cv.email}})
{% endif %}
{% if cv.location %}
- Location: {{cv.location}}
{% endif %}
{% if cv.website %}
- Website: [{{cv.website|replace("https://","")|replace("/","")}}]({{cv.website}})
{% endif %}
{% if cv.social_networks %}
    {% for network in cv.social_networks %}
- {{network.network}}: [{{network.username}}]({{network.url}})
    {% endfor %}
{% endif %}
- PDF: [daniel-petty-resume.pdf](https://github.com/dan-petty/resume/releases/latest/download/daniel-petty-resume.pdf) of the latest release
