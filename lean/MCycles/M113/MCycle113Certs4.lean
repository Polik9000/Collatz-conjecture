import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 12..15
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_12 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_12 = true := by
  decide +kernel

theorem certs113_13 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_13 = true := by
  decide +kernel

theorem certs113_14 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_14 = true := by
  decide +kernel

theorem certs113_15 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_15 = true := by
  decide +kernel

end Collatz
