import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1116..1119
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1116 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1116 = true := by
  decide +kernel

theorem certs113_1117 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1117 = true := by
  decide +kernel

theorem certs113_1118 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1118 = true := by
  decide +kernel

theorem certs113_1119 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1119 = true := by
  decide +kernel

end Collatz
