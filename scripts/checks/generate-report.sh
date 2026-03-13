#!/usr/bin/env bash
set -euo pipefail
TECH="./dashboards/technical/latest-findings.json"
EXEC="./dashboards/executive/latest-summary.md"
mkdir -p ./dashboards/technical ./dashboards/executive

python3 - <<'PY'
import json,glob,datetime
files=glob.glob('./dashboards/technical/findings-*.json')
allf=[]
for f in files:
    try:
        d=json.load(open(f))
        allf.extend(d.get('findings',[]))
    except Exception:
        pass
out={"timestamp":datetime.datetime.utcnow().isoformat()+"Z","findings":allf}
json.dump(out,open('./dashboards/technical/latest-findings.json','w'),indent=2)
crit=sum(1 for x in allf if x.get('severity')=='CRITICAL')
high=sum(1 for x in allf if x.get('severity')=='HIGH')
with open('./dashboards/executive/latest-summary.md','w') as f:
    f.write('# Homelab Security Executive Summary\n\n')
    f.write(f'- Critical findings: {crit}\n')
    f.write(f'- High findings: {high}\n')
    if crit==0 and high==0:
        f.write('- Overall status: **Good**\n')
    else:
        f.write('- Overall status: **Action required**\n')
PY

echo "Generated: $TECH and $EXEC"
