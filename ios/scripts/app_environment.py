"""Read the same compile-time app environment as the Flutter application."""

import base64
from enum import Enum
import os


class AppEnvironment(Enum):
    DEV = "dev"
    PROD = "prod"


def app_environment() -> AppEnvironment:
    code = "prod"
    for encoded in os.environ.get("DART_DEFINES", "").split(","):
        if not encoded:
            continue
        define = base64.b64decode(encoded, validate=True).decode("utf-8")
        key, separator, value = define.partition("=")
        if separator and key == "APP_ENVIRONMENT":
            code = value or "prod"
    return AppEnvironment(code)


if __name__ == "__main__":
    print(app_environment().value)
