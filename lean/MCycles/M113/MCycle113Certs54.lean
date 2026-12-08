import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 212..215
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_212 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_212 = true := by
  decide +kernel

theorem certs113_213 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_213 = true := by
  decide +kernel

theorem certs113_214 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_214 = true := by
  decide +kernel

theorem certs113_215 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_215 = true := by
  decide +kernel

end Collatz
