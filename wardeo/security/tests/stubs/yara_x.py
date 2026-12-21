"""Stand-in for yara-x, used by the tests only when it is not installed. It knows one rule
shape: rule NAME { strings: $a = "TEXT" condition: $a }."""
import re
from types import SimpleNamespace

RULE = re.compile(r'rule (\w+) \{ strings: \$a = "([^"]*)" condition: \$a \}')


class Compiler:
    def __init__(self):
        self.rules, self.namespace = [], "default"

    def new_namespace(self, name):
        self.namespace = name

    def add_source(self, text):
        self.rules += [(self.namespace, n, s.encode()) for n, s in RULE.findall(text)]

    def build(self):
        return Rules(self.rules)


class Rules:
    def __init__(self, rules):
        self.rules = rules

    def scan(self, data):
        return SimpleNamespace(matching_rules=[SimpleNamespace(namespace=ns, identifier=n)
                                               for ns, n, s in self.rules if s in data])
