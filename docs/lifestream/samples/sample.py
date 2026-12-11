"""Retrying HTTP client with simple metrics."""
import json
import logging
import time
from dataclasses import dataclass, field
from typing import Optional

import requests

LOG = logging.getLogger(__name__)
MAX_RETRIES = 3
BACKOFF_SECONDS = 0.5


class FetchError(Exception):
    """Raised when every retry has failed."""


@dataclass
class Stats:
    attempts: int = 0
    failures: int = 0
    latencies: list = field(default_factory=list)

    def record(self, elapsed: float, ok: bool) -> None:
        self.attempts += 1
        if not ok:
            self.failures += 1
        self.latencies.append(elapsed)

    @property
    def mean_latency(self) -> float:
        if not self.latencies:
            return 0.0
        return sum(self.latencies) / len(self.latencies)


class Client:
    def __init__(self, base_url: str, token: Optional[str] = None) -> None:
        self.base_url = base_url.rstrip("/")
        self.session = requests.Session()
        self.stats = Stats()
        if token:
            self.session.headers["Authorization"] = f"Bearer {token}"

    def fetch(self, path: str) -> dict:
        url = f"{self.base_url}/{path.lstrip('/')}"
        for attempt in range(1, MAX_RETRIES + 1):
            started = time.monotonic()
            try:
                response = self.session.get(url, timeout=10)
                response.raise_for_status()
                self.stats.record(time.monotonic() - started, True)
                return response.json()
            except requests.RequestException as exc:
                self.stats.record(time.monotonic() - started, False)
                LOG.warning("attempt %d failed: %s", attempt, exc)
                time.sleep(BACKOFF_SECONDS * attempt)
            finally:
                LOG.debug("finished attempt %d", attempt)
        raise FetchError(f"gave up after {MAX_RETRIES} attempts: {url}")


def main() -> None:
    client = Client("https://api.example.com", token=None)
    data = client.fetch("/v1/status")
    print(json.dumps(data, indent=2))
    print("mean latency:", round(client.stats.mean_latency, 3))


if __name__ == "__main__":
    main()
