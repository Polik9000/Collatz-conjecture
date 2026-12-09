import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 232..235
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_232 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_232 = true := by
  decide +kernel

theorem certs113_233 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_233 = true := by
  decide +kernel

theorem certs113_234 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_234 = true := by
  decide +kernel

theorem certs113_235 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_235 = true := by
  decide +kernel

end Collatz
