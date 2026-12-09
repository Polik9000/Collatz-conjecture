import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1136..1139
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1136 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1136 = true := by
  decide +kernel

theorem certs113_1137 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1137 = true := by
  decide +kernel

theorem certs113_1138 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1138 = true := by
  decide +kernel

theorem certs113_1139 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1139 = true := by
  decide +kernel

end Collatz
