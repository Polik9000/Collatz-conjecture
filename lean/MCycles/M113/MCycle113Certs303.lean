import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1208..1211
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1208 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1208 = true := by
  decide +kernel

theorem certs113_1209 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1209 = true := by
  decide +kernel

theorem certs113_1210 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1210 = true := by
  decide +kernel

theorem certs113_1211 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1211 = true := by
  decide +kernel

end Collatz
