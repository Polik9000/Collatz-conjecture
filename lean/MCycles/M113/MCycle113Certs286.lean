import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1140..1143
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1140 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1140 = true := by
  decide +kernel

theorem certs113_1141 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1141 = true := by
  decide +kernel

theorem certs113_1142 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1142 = true := by
  decide +kernel

theorem certs113_1143 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1143 = true := by
  decide +kernel

end Collatz
