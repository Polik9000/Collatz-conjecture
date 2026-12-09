import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 492..495
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_492 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_492 = true := by
  decide +kernel

theorem certs113_493 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_493 = true := by
  decide +kernel

theorem certs113_494 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_494 = true := by
  decide +kernel

theorem certs113_495 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_495 = true := by
  decide +kernel

end Collatz
