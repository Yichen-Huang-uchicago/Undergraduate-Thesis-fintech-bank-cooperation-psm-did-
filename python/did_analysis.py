"""Optional Python replication skeleton (for portfolio).

This script demonstrates how you could replicate the DID in Python using `linearmodels`.
It expects `work_sample_fintech_psm_did/data/USA.dta` (not included).

Usage:
    python did_analysis.py

"""

from pathlib import Path
import pandas as pd

try:
    from linearmodels.panel import PanelOLS
except ImportError as e:
    raise SystemExit(
        "Missing dependency `linearmodels`. Install with: pip install linearmodels"
    ) from e


ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "work_sample_fintech_psm_did" / "data" / "USA.dta"

def main():
    if not DATA.exists():
        raise SystemExit(f"Dataset not found: {DATA}")

    df = pd.read_stata(DATA)

    # Ensure panel index
    df = df.set_index(["CITY", "Year"]).sort_index()

    # Main DID
    y = df["INC"]
    X = df[["TREAT_AFTER", "lnASSET", "LDR", "EA", "CAR"]]
    X = X.assign(const=1.0)

    # Bank + year fixed effects via entity/time effects
    model = PanelOLS(y, X, entity_effects=True, time_effects=True)
    res = model.fit(cov_type="clustered", cluster_entity=True)

    print(res.summary)

if __name__ == "__main__":
    main()
