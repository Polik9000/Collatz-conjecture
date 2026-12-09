import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 500..503
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_500 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_500 = true := by
  decide +kernel

theorem certs113_501 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_501 = true := by
  decide +kernel

theorem certs113_502 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_502 = true := by
  decide +kernel

theorem certs113_503 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_503 = true := by
  decide +kernel

end Collatz
