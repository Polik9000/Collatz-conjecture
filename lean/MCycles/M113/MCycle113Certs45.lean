import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 176..179
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_176 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_176 = true := by
  decide +kernel

theorem certs113_177 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_177 = true := by
  decide +kernel

theorem certs113_178 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_178 = true := by
  decide +kernel

theorem certs113_179 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_179 = true := by
  decide +kernel

end Collatz
