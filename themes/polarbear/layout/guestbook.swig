{% extends '_layout.swig' %}
{% block content %}
  <article class="post page-guestbook">
    <header class="post-header"><h1 class="post-title">{{ page.title || 'Guestbook' }}</h1></header>
    <div class="post-content">{{ page.content | safe }}</div>
    {% if page.atabook %}
      <iframe class="guestbook-frame" title="Guestbook"
              src="https://{{ page.atabook | escape }}.atabook.org/"></iframe>
      <p><a href="https://{{ page.atabook | escape }}.atabook.org/">Open guestbook in a new tab</a></p>
    {% else %}
      {% include '_partial/guestbook_cusdis.swig' %}
    {% endif %}
  </article>
{% endblock %}
