#!/usr/bin/env python3
"""FDHT Declaration Surface Comparator

Compares two JSONL declaration inventories for structural equivalence.
"""

import json
import sys
from pathlib import Path
from collections import defaultdict

def load_jsonl(path):
    """Load JSONL file into list of records."""
    records = []
    with open(path) as f:
        for line in f:
            line = line.strip()
            if line:
                records.append(json.loads(line))
    return records

def compare_surfaces(left_path, right_path):
    """Compare two declaration surfaces."""
    left = load_jsonl(left_path)
    right = load_jsonl(right_path)
    
    left_names = {r['declaration']: r for r in left}
    right_names = {r['declaration']: r for r in right}
    
    all_names = set(left_names.keys()) | set(right_names.keys())
    
    results = {
        'left_count': len(left),
        'right_count': len(right),
        'common': 0,
        'missing': 0,
        'new': 0,
        'identical': 0,
        'different': 0,
        'declarations': []
    }
    
    for name in sorted(all_names):
        if name not in left_names:
            results['new'] += 1
            results['declarations'].append({
                'name': name,
                'status': 'NEW_ON_RIGHT'
            })
        elif name not in right_names:
            results['missing'] += 1
            results['declarations'].append({
                'name': name,
                'status': 'MISSING_ON_RIGHT'
            })
        else:
            results['common'] += 1
            l = left_names[name]
            r = right_names[name]
            
            # Compare
            if l['category'] != r['category']:
                results['different'] += 1
                results['declarations'].append({
                    'name': name,
                    'status': 'CATEGORY_CHANGE',
                    'left': l['category'],
                    'right': r['category']
                })
            elif l['typeExpr'] != r['typeExpr']:
                results['different'] += 1
                results['declarations'].append({
                    'name': name,
                    'status': 'TYPE_CHANGE'
                })
            elif set(l.get('axioms', [])) != set(r.get('axioms', [])):
                results['different'] += 1
                results['declarations'].append({
                    'name': name,
                    'status': 'AXIOM_FOOTPRINT_CHANGE',
                    'left': l.get('axioms', []),
                    'right': r.get('axioms', [])
                })
            else:
                results['identical'] += 1
                results['declarations'].append({
                    'name': name,
                    'status': 'IDENTICAL'
                })
    
    return results

def main():
    if len(sys.argv) != 3:
        print("Usage: fdht_surface_compare.py <left.jsonl> <right.jsonl>")
        sys.exit(1)
    
    results = compare_surfaces(sys.argv[1], sys.argv[2])
    print(json.dumps(results, indent=2))
    
    # Summary
    print(f"\nSummary:")
    print(f"  Left: {results['left_count']}")
    print(f"  Right: {results['right_count']}")
    print(f"  Common: {results['common']}")
    print(f"  Identical: {results['identical']}")
    print(f"  Different: {results['different']}")
    print(f"  Missing: {results['missing']}")
    print(f"  New: {results['new']}")

if __name__ == '__main__':
    main()
