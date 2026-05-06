"""Estimate booking forecasts using single-exponential smoothing."""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Iterable

ALPHA = 0.3
SEASONS = 7


@dataclass(frozen=True)
class Forecast:
    point: float
    lower: float
    upper: float


def smooth(values: Iterable[float], alpha: float = ALPHA) -> list[float]:
    """Single-exponential smoothing over a numeric sequence."""
    out: list[float] = []
    s = 0.0
    for i, v in enumerate(values):
        s = v if i == 0 else alpha * v + (1 - alpha) * s
        out.append(s)
    return out


def forecast(values: list[float]) -> Forecast | None:
    if len(values) < SEASONS:
        return None
    smoothed = smooth(values)
    point = smoothed[-1]
    sigma = math.sqrt(sum((v - point) ** 2 for v in values) / len(values))
    return Forecast(point=point, lower=point - 1.96 * sigma, upper=point + 1.96 * sigma)


if __name__ == "__main__":
    series = [120, 135, 142, 130, 128, 145, 160, 155, 162, 170]
    result = forecast(series)
    if result is not None:
        print(f"forecast: {result.point:.1f} ({result.lower:.1f} - {result.upper:.1f})")
