import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1096..1099
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1096 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1096 = true := by
  decide +kernel

theorem certs113_1097 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1097 = true := by
  decide +kernel

theorem certs113_1098 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1098 = true := by
  decide +kernel

theorem certs113_1099 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1099 = true := by
  decide +kernel

end Collatz
