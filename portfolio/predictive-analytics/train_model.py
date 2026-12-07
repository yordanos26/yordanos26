"""Fit ridge regression on 2024; evaluate on untouched 2025. Requires numpy."""
from pathlib import Path
import csv, math, json
import numpy as np
root = Path(__file__).resolve().parent
with (root / "data.csv").open() as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["Segment"] for r in rows})
def features(r):
    year, month, *_ = map(int, r["Date"].split("-"))
    t = (year-2024)*12+month-1
    return [1,t,math.sin(t*math.pi/6),math.cos(t*math.pi/6)] + [int(r["Segment"]==g) for g in groups[1:]]
train = [r for r in rows if r["Date"] < "2025-01-01"]
test = [r for r in rows if r["Date"] >= "2025-01-01"]
X = np.array([features(r) for r in train])
y = np.array([float(r["ActualDemand"]) for r in train])
penalty = np.eye(X.shape[1]) * 0.1
penalty[0,0] = 0
coef = np.linalg.solve(X.T@X + penalty, X.T@y)
actual = np.array([float(r["ActualDemand"]) for r in test])
pred = np.array([features(r) for r in test]) @ coef
baseline = np.array([float(r["PredictedDemand"]) for r in test])
def metrics(p):
    error = np.abs(actual-p)
    return {"MAE":float(error.mean()),"WAPE":float(error.sum()/actual.sum())}
print(json.dumps({"coefficients":coef.tolist(),"model":metrics(pred),"baseline":metrics(baseline)},indent=2))
