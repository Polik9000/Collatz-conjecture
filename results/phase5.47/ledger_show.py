import sys,json
pat=sys.argv[1]; t=0
for l in open('ledger.jsonl'):
    r=json.loads(l)
    if pat in r['label']:
        print(r['label'],r.get('rc'),r['wall_s'],r['user_s'],r['sys_s'],r.get('maxrss_kb')); t+=r['user_s']+r['sys_s']
print('cpu total',round(t,1))
