import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 208..211
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_208 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_208 = true := by
  decide +kernel

theorem certs113_209 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_209 = true := by
  decide +kernel

theorem certs113_210 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_210 = true := by
  decide +kernel

theorem certs113_211 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_211 = true := by
  decide +kernel

end Collatz
