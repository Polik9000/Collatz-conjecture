import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1228..1231
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1228 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1228 = true := by
  decide +kernel

theorem certs113_1229 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1229 = true := by
  decide +kernel

theorem certs113_1230 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1230 = true := by
  decide +kernel

theorem certs113_1231 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1231 = true := by
  decide +kernel

end Collatz
