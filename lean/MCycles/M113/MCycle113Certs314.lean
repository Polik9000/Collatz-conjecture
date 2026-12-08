import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1252..1255
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1252 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1252 = true := by
  decide +kernel

theorem certs113_1253 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1253 = true := by
  decide +kernel

theorem certs113_1254 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1254 = true := by
  decide +kernel

theorem certs113_1255 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1255 = true := by
  decide +kernel

end Collatz
