import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1044..1047
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1044 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1044 = true := by
  decide +kernel

theorem certs113_1045 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1045 = true := by
  decide +kernel

theorem certs113_1046 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1046 = true := by
  decide +kernel

theorem certs113_1047 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1047 = true := by
  decide +kernel

end Collatz
