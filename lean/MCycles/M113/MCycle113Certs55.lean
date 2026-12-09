import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 216..219
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_216 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_216 = true := by
  decide +kernel

theorem certs113_217 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_217 = true := by
  decide +kernel

theorem certs113_218 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_218 = true := by
  decide +kernel

theorem certs113_219 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_219 = true := by
  decide +kernel

end Collatz
