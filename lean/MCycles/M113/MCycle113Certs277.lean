import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1104..1107
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1104 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1104 = true := by
  decide +kernel

theorem certs113_1105 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1105 = true := by
  decide +kernel

theorem certs113_1106 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1106 = true := by
  decide +kernel

theorem certs113_1107 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1107 = true := by
  decide +kernel

end Collatz
