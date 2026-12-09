import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1120..1123
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1120 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1120 = true := by
  decide +kernel

theorem certs113_1121 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1121 = true := by
  decide +kernel

theorem certs113_1122 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1122 = true := by
  decide +kernel

theorem certs113_1123 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1123 = true := by
  decide +kernel

end Collatz
