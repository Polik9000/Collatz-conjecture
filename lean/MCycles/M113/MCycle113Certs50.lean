import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 196..199
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_196 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_196 = true := by
  decide +kernel

theorem certs113_197 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_197 = true := by
  decide +kernel

theorem certs113_198 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_198 = true := by
  decide +kernel

theorem certs113_199 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_199 = true := by
  decide +kernel

end Collatz
