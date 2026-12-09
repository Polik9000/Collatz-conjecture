import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 220..223
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_220 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_220 = true := by
  decide +kernel

theorem certs113_221 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_221 = true := by
  decide +kernel

theorem certs113_222 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_222 = true := by
  decide +kernel

theorem certs113_223 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_223 = true := by
  decide +kernel

end Collatz
