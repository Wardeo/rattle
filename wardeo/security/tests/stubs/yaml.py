"""Stand-in for PyYAML, used by the tests only when it is not installed: the fixtures are JSON."""
import json


def safe_load(text):
    return json.loads(text)
