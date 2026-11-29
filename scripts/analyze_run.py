# analyze_run.py: St, Cd and Cl extrema of the last periods of a run log. Usage: python3 analyze_run.py runs/TAG.csv [T0]
import csv, sys, numpy as np
r = list(csv.DictReader(open(sys.argv[1])))
t0 = float(sys.argv[2]) if len(sys.argv) > 2 else 8.0
t = np.array([float(x["t"]) for x in r]); cd = np.array([float(x["Cd"]) for x in r])
cl = np.array([float(x["Cl"]) for x in r]); dp = np.array([float(x["dp"]) for x in r])
m = t > t0
zc = [t[m][i] - cl[m][i] * (t[m][i+1] - t[m][i]) / (cl[m][i+1] - cl[m][i]) for i in range(m.sum() - 1) if cl[m][i] < 0 <= cl[m][i+1]]
T = np.diff(zc)
print("window (%.1f, %.1f]  periods used %d" % (t0, t[-1], len(T)))
print("St = %.4f   Cd max = %.4f  min = %.4f   Cl max = %.4f  min = %.4f   dp range [%.3f, %.3f]"
      % (0.1 / T.mean(), cd[m].max(), cd[m].min(), cl[m].max(), cl[m].min(), dp[m].min(), dp[m].max()))
