"""Convert independently authored local-time oracles, not parser outputs, to Lab schema v1."""
from pathlib import Path
from datetime import datetime, timezone
from zoneinfo import ZoneInfo
from collections import Counter
import json, hashlib, re, unicodedata, random

ROOT = Path(__file__).resolve().parent
# The input utterances and local due dates in valid.tsv were authored together.
# This script only serializes them and converts explicit local dates to UTC.
CONTEXTS = {
    'base': ('2026-12-01 12:00', 'Europe/Moscow'),
    'year_end': ('2026-12-31 09:00', 'Europe/Moscow'),
    'late_year': ('2026-12-31 23:30', 'Europe/Moscow'),
    'leap': ('2028-02-27 12:00', 'Europe/Moscow'),
    'dst_spring': ('2027-03-27 12:00', 'Europe/Berlin'),
    'dst_elapsed': ('2027-03-28 01:30', 'Europe/Berlin'),
    'dst_fall': ('2027-10-30 12:00', 'Europe/Berlin'),
    'ny_spring': ('2027-03-13 12:00', 'America/New_York'),
    'tokyo': ('2026-12-01 12:00', 'Asia/Tokyo'),
    'ny': ('2026-12-01 12:00', 'America/New_York'),
    'riga': ('2026-12-01 12:00', 'Europe/Riga'),
}
# Match the existing lab's distinction between known semantic errors and
# clarification/unsupported conditions. Never allow runtime or JSON failures.
ERROR_CODES = {
    'invalid_date': ['date_invalid'],
    'invalid_clock': ['date_invalid'],
    'past': ['date_past'],
    'invalid_interval': ['date_invalid'],
    'conflicting_schedule': ['parameters_conflict','request_incomplete','model_reported_issues'],
    'ambiguous': ['request_incomplete','model_reported_issues'],
    'unsupported_repeat': ['recurrence_unsupported','request_incomplete','model_reported_issues'],
    'missing_or_multi': ['title_missing','request_incomplete','parameters_conflict','model_reported_issues'],
    'control_conflict': ['parameters_conflict','request_incomplete','model_reported_issues'],
    'unsupported_condition': ['request_incomplete','model_reported_issues','parameters_conflict'],
}

def write_json(path, obj):
    path.write_text(json.dumps(obj, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')

def iso(dt):
    return dt.astimezone(timezone.utc).isoformat(timespec='seconds').replace('+00:00','Z')

def localdt(s, zone):
    naive = datetime.fromisoformat(s)
    tz = ZoneInfo(zone)
    a, b = naive.replace(tzinfo=tz, fold=0), naive.replace(tzinfo=tz, fold=1)
    assert a.utcoffset() == b.utcoffset(), (s, zone, 'ambiguous or missing local time')
    assert a.astimezone(timezone.utc).astimezone(tz).replace(tzinfo=None)==naive
    return a

def opts(s):
    o = s.split(',') if s else []
    assert len(o)==len(set(o))
    for x in o:
        assert x in ('A0','A1','C0','C1','NA') or x.startswith('ctx:'), x
    name = next((x[4:] for x in o if x.startswith('ctx:')), 'base')
    now, zone = CONTEXTS[name]
    return o, localdt(now, zone), zone

def canonical(s):
    return re.sub(r'[^\w]+',' ',unicodedata.normalize('NFKC', s).casefold().replace('ё','е')).strip()

def rows(name, n):
    data = [line.split('|') for line in (ROOT/name).read_text(encoding='utf-8').splitlines() if line and not line.startswith('#')]
    assert len(data)==200, (name,len(data))
    assert all(len(r)==n for r in data), [r for r in data if len(r)!=n]
    assert all(v==20 for v in Counter(r[0] for r in data).values())
    return data

cases, notes = [], {}
for i,(category,text,title,due,rec,options) in enumerate(rows('valid.tsv',6),1):
    flags, now, zone = opts(options)
    id = f'chat400_v{i:03}'
    precision = 'none' if due=='-' else ('time' if ' ' in due else 'day')
    date = None if due=='-' else localdt(due,zone)
    if date:
        assert (date.date() >= now.date() if precision=='day' else date.astimezone(timezone.utc)>now.astimezone(timezone.utc)), (id,text,due,now)
    alarm = precision=='time'
    calendar = date is not None and 'NA' not in flags
    if 'A0' in flags: alarm=False
    if 'A1' in flags: alarm=True
    if 'C0' in flags: calendar=False
    if 'C1' in flags: calendar=True
    assert not alarm or precision=='time'
    assert date or not calendar
    rule = None
    if rec:
        parts = rec.split(':')
        unit,interval=parts[:2]; interval=int(interval)
        weekdays=[];month_day=None
        if unit=='weekdays': weekdays=sorted(map(int,parts[2].split(',')))
        elif len(parts)==3: month_day=int(parts[2])
        assert unit in ('minutes','hours','days','weeks','weekdays','months')
        assert 1<=interval<=(1440 if unit=='minutes' else 365)
        assert date
        if weekdays: assert interval==1 and (date.isoweekday()%7+1) in weekdays
        if month_day: assert unit=='months' and date.day==month_day and 1<=month_day<=31
        if unit in ('minutes','hours'):
            assert (date.astimezone(timezone.utc)-now.astimezone(timezone.utc)).total_seconds()==interval*(60 if unit=='minutes' else 3600), (id,text)
        rule={'unit':unit,'interval':interval,'weekdays':weekdays,'monthDay':month_day}
    draft={'title':title,'date':iso(date) if date else None,'precision':precision,'alarm':alarm,'calendar':calendar,'recurrence':rule}
    cases.append({'id':id,'category':category,'text':text,'now':iso(now),'timeZone':zone,'locale':'ru_RU','calendarAvailable':'NA' not in flags,'fixture':id,'expected':{'outcome':'draft','draft':draft}})
    notes[id]={'expectedLocalDate':due if date else None,'expectedTitle':title,'flags':flags}

for i,(category,text,reason,options) in enumerate(rows('invalid.tsv',4),1):
    flags, now, zone=opts(options); id=f'chat400_r{i:03}'
    codes=list(ERROR_CODES[category])
    # Separate product-level unsupported rules from intrinsic invalid values.
    if category=='invalid_date' and 'диапазон' in reason: kind='unsupported_limit'
    elif category=='invalid_interval' and ('поддерживаем' in reason or 'превышает' in reason): kind='unsupported_limit'
    elif category=='invalid_clock' and 'Дважды' in reason: kind='ambiguous'
    elif category in ('invalid_date','invalid_clock','past','invalid_interval'): kind='invalid'
    elif category=='ambiguous': kind='ambiguous'
    elif category in ('unsupported_repeat','unsupported_condition'): kind='unsupported'
    elif category=='conflicting_schedule': kind='unsupported' if 'не поддерживается' in reason or 'вне поддерживаемого' in reason else 'conflict_or_multiple'
    elif category=='control_conflict': kind='unsupported' if 'не представим' in reason else 'conflict_or_missing'
    else: kind='missing_or_out_of_scope'
    # Existing lab uses date_invalid for invalid bounds and DST folds/gaps;
    # allow clarification for explicitly unsupported syntax, not arbitrary errors.
    if category=='invalid_date' and ('.' in text or 'Восемьдесят' in text or '10000' in text): codes+=['request_incomplete','model_reported_issues']
    if category=='invalid_interval' and ('минус' in text or '-' in text or kind=='unsupported_limit'): codes+=['request_incomplete','model_reported_issues','recurrence_unsupported']
    if category=='past' and ('Вчера' in text or 'Позавчера' in text): codes+=['request_incomplete','model_reported_issues']
    if category=='control_conflict' and ('без конкретного времени' in reason or 'без даты' in reason): codes+=['date_invalid','date_past']
    if category=='unsupported_condition' and ('секунд' in reason.lower() or 'Секунд' in reason): codes+=['date_invalid']
    cases.append({'id':id,'category':category,'text':text,'now':iso(now),'timeZone':zone,'locale':'ru_RU','calendarAvailable':'NA' not in flags,'fixture':id,'expected':{'outcome':'rejection','errorCodes':list(dict.fromkeys(codes))}})
    notes[id]={'reason':reason,'negativeKind':kind,'flags':flags}

assert len(cases)==400
assert len({x['id'] for x in cases})==400
assert len({canonical(x['text']) for x in cases})==400
assert Counter(x['expected']['outcome'] for x in cases)=={'draft':200,'rejection':200}
assert all(x['text'].strip() for x in cases)
# Interleave outcomes and categories by a reproducible shuffle; no labels in input text.
random.Random(20261204).shuffle(cases)
write_json(ROOT/'dataset.json',{'schemaVersion':1,'contract':'flat-0.6.0.6','cases':cases})
write_json(ROOT/'native-catalog.json',{c['fixture']:{'provenance':'Native ID registration only; not a fixture/model answer; do not run in fixture mode','json':'null'} for c in cases})
write_json(ROOT/'oracle-notes.json',notes)
write_json(ROOT/'seal.json',{'name':'chat-heldout-400','source_reference':'58047f0df5ba7b1b77b02b51deadcf4364fd424b','cases':400,'valid':200,'rejection':200,'sha256':{name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in ('dataset.json','native-catalog.json','oracle-notes.json','valid.tsv','invalid.tsv')}})
print('Counts',Counter(c['expected']['outcome'] for c in cases))
print('Categories',Counter(c['category'] for c in cases))
print('Timezones',Counter(c['timeZone'] for c in cases))
print('Negative kinds',Counter(x['negativeKind'] for x in notes.values() if 'negativeKind' in x))
