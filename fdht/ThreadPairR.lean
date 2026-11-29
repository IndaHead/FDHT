import FDHT_Audit_ArbitraryCollision
import FDHTThreadCore

open KernelExprContext

variable
    {Store : Sort u}
    {Location : Sort v}

-- ThreadPair from FDHTThreadCore

-- projectThreadPair from FDHTThreadCore

/-- R relates the projected left and right trajectories. -/
def ProjectedRelated
    (R : TrajectoryBoundary resolve →
         TrajectoryBoundary resolve → Prop)
    (p : ThreadPair resolve) : Prop :=
  R (trajectoryProjection resolve p.left)
    (trajectoryProjection resolve p.right)

#check ProjectedRelated
