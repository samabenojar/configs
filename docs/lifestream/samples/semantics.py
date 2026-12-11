MAX_RETRIES = 3

class Client:
    def fetch(self, url: str) -> int:
        for attempt in range(MAX_RETRIES):
            try:
                return self.session.get(url)
            except TimeoutError:
                raise RuntimeError("failed") from None
        return 0
