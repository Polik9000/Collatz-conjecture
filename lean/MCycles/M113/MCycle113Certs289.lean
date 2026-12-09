import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1152..1155
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1152 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1152 = true := by
  decide +kernel

theorem certs113_1153 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1153 = true := by
  decide +kernel

theorem certs113_1154 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1154 = true := by
  decide +kernel

theorem certs113_1155 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1155 = true := by
  decide +kernel

end Collatz
