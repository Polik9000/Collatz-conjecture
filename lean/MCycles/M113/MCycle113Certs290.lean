import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1156..1159
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1156 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1156 = true := by
  decide +kernel

theorem certs113_1157 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1157 = true := by
  decide +kernel

theorem certs113_1158 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1158 = true := by
  decide +kernel

theorem certs113_1159 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1159 = true := by
  decide +kernel

end Collatz
