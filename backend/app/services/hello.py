_greeting_message = "Hello, Evgeny!"


def get_hello_message() -> str:
    return _greeting_message


def set_hello_message(message: str) -> str:
    global _greeting_message
    _greeting_message = message
    return _greeting_message
