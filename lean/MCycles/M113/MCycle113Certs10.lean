import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 36..39
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_36 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_36 = true := by
  decide +kernel

theorem certs113_37 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_37 = true := by
  decide +kernel

theorem certs113_38 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_38 = true := by
  decide +kernel

theorem certs113_39 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_39 = true := by
  decide +kernel

end Collatz
