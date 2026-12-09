import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1148..1151
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1148 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1148 = true := by
  decide +kernel

theorem certs113_1149 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1149 = true := by
  decide +kernel

theorem certs113_1150 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1150 = true := by
  decide +kernel

theorem certs113_1151 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1151 = true := by
  decide +kernel

end Collatz
