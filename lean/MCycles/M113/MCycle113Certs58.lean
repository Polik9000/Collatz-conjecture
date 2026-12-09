import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 228..231
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_228 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_228 = true := by
  decide +kernel

theorem certs113_229 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_229 = true := by
  decide +kernel

theorem certs113_230 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_230 = true := by
  decide +kernel

theorem certs113_231 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_231 = true := by
  decide +kernel

end Collatz
