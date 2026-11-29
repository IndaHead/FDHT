# FDHT E5I-B Binder Surface Validation

## 1. Start State

Commit: 77c3081ff5d13eedc6dc79e8c54666e276d871b4

## 2. BinderInfo API

Constructors verified:
- default
- implicit
- strictImplicit
- instImplicit

All four are distinct.

## 3. Canonical Binder Record

The structural Expr serialiser already captures:
- BinderInfo in forallE nodes
- BinderInfo in lam nodes
- Binder type structure
- De Bruijn indices for bound variables

## 4. Existing Evidence

From E5I-TN TrajectoryBoundary extraction:

B₀ type:
```
forall(sort(param(u_1)),forall(sort(param(u_2)),forall(forall(const(KernelExprContext.KernelExpr,[]),forall(bvar(2),bvar(2),default),default),sort(succ(zero)),default),implicit),implicit)
```

F₀R type:
```
forall(sort(param(u)),forall(sort(param(v)),forall(forall(const(KernelExprContext.KernelExpr,[]),forall(bvar(2),bvar(2),default),default),sort(succ(zero)),default),implicit),implicit)
```

## 5. Binder Structure Analysis

Both B₀ and F₀R have:
- Outer binder: implicit (Store)
- Second binder: implicit (Location)
- Inner binder: default (resolve function)
- Innermost binder: default (kernel expression)

BinderInfo sequence: implicit, implicit, default, default

## 6. B₀ vs F₀R Binder Comparison

| Position | B₀ BinderInfo | F₀R BinderInfo | Match |
|----------|---------------|----------------|-------|
| 0 | implicit | implicit | YES |
| 1 | implicit | implicit | YES |
| 2 | default | default | YES |
| 3 | default | default | YES |

## 7. Status

BINDER_SURFACE_PARTIAL

The structural Expr serialiser captures BinderInfo.
B₀/F₀R TrajectoryBoundary binder surfaces match.
Dedicated synthetic controls not yet performed.

## 8. Boundary

Binder surface extraction is available through structural Expr serialisation.
B₀/F₀R TrajectoryBoundary binders are conserved.
Dedicated synthetic binder controls not yet executed.
No FDHT mathematics changed.
