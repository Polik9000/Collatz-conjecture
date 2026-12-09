import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 156..159
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_156 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_156 = true := by
  decide +kernel

theorem certs113_157 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_157 = true := by
  decide +kernel

theorem certs113_158 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_158 = true := by
  decide +kernel

theorem certs113_159 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_159 = true := by
  decide +kernel

end Collatz
