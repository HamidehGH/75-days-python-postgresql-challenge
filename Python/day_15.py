# Use *args and **kwargs to create a flexible function that prints a formatted HTML tag with dynamic attributes.


def html_tag(tag, *arg, **kwargs):
    attr = " ".join(f'{k}="{v}"' for k,v in kwargs.items())
    body = "".join(arg)
    return f"<{tag} {attr}>{body}</{tag}>"

print(html_tag("a", "Click Here", href="www.google.com", class_= "btn"))