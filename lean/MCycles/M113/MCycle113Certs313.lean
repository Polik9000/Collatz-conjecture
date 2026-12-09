import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1248..1251
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1248 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1248 = true := by
  decide +kernel

theorem certs113_1249 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1249 = true := by
  decide +kernel

theorem certs113_1250 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1250 = true := by
  decide +kernel

theorem certs113_1251 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1251 = true := by
  decide +kernel

end Collatz
