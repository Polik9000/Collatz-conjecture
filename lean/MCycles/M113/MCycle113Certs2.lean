import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 4..7
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_4 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_4 = true := by
  decide +kernel

theorem certs113_5 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_5 = true := by
  decide +kernel

theorem certs113_6 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_6 = true := by
  decide +kernel

theorem certs113_7 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_7 = true := by
  decide +kernel

end Collatz
