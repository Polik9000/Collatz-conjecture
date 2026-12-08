import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 472..475
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_472 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_472 = true := by
  decide +kernel

theorem certs113_473 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_473 = true := by
  decide +kernel

theorem certs113_474 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_474 = true := by
  decide +kernel

theorem certs113_475 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_475 = true := by
  decide +kernel

end Collatz
