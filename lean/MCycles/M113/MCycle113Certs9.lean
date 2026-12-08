import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 32..35
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_32 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_32 = true := by
  decide +kernel

theorem certs113_33 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_33 = true := by
  decide +kernel

theorem certs113_34 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_34 = true := by
  decide +kernel

theorem certs113_35 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_35 = true := by
  decide +kernel

end Collatz
