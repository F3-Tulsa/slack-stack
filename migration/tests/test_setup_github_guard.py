"""deploy.sh --setup-github sets the flags this region's deploy reads."""

from __future__ import annotations

from pathlib import Path

_DEPLOY = Path(__file__).resolve().parents[2] / "deploy.sh"


def test_setup_github_sets_the_flags_this_region_needs():
    text = _DEPLOY.read_text(encoding="utf-8")
    setup = text.split("run_setup_github() {", 1)[1].split("\n}\n", 1)[0]
    assert "F3Nation-Community" not in text
    assert "ENABLE_XRAY" in setup
    assert "RUN_EXTEND_SCHEDULE" in setup
    assert "CREATE_OAUTH_TABLES" not in setup
    assert "PAXMINER_SCHEMA" not in setup
    assert "QSIGNUPS_SCHEMA" not in setup
    assert "SLACKBLAST_SCHEMA" not in setup
