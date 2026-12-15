def create_app(*args, **kwargs):
    # Taxonomy imports during population should not launch the Flask app.
    from webserver.app import create_app as factory
    return factory(*args, **kwargs)


__all__ = ["create_app"]
