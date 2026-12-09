import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 444..447
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_444 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_444 = true := by
  decide +kernel

theorem certs113_445 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_445 = true := by
  decide +kernel

theorem certs113_446 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_446 = true := by
  decide +kernel

theorem certs113_447 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_447 = true := by
  decide +kernel

end Collatz
