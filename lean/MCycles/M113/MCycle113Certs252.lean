import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1004..1007
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1004 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1004 = true := by
  decide +kernel

theorem certs113_1005 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1005 = true := by
  decide +kernel

theorem certs113_1006 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1006 = true := by
  decide +kernel

theorem certs113_1007 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1007 = true := by
  decide +kernel

end Collatz
