import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1124..1127
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1124 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1124 = true := by
  decide +kernel

theorem certs113_1125 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1125 = true := by
  decide +kernel

theorem certs113_1126 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1126 = true := by
  decide +kernel

theorem certs113_1127 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1127 = true := by
  decide +kernel

end Collatz
