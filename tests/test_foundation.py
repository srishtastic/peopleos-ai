"""Smoke tests for the project environment."""

import sys


def test_python_environment() -> None:
    assert sys.version_info >= (3, 11)


def test_basic_calculation() -> None:
    assert sum([10, 20, 30]) == 60
