import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1108..1111
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1108 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1108 = true := by
  decide +kernel

theorem certs113_1109 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1109 = true := by
  decide +kernel

theorem certs113_1110 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1110 = true := by
  decide +kernel

theorem certs113_1111 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1111 = true := by
  decide +kernel

end Collatz
