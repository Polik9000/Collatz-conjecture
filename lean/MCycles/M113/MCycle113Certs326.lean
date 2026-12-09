import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1300..1303
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1300 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1300 = true := by
  decide +kernel

theorem certs113_1301 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1301 = true := by
  decide +kernel

theorem certs113_1302 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1302 = true := by
  decide +kernel

theorem certs113_1303 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1303 = true := by
  decide +kernel

end Collatz
