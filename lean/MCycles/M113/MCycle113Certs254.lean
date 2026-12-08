import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1012..1015
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1012 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1012 = true := by
  decide +kernel

theorem certs113_1013 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1013 = true := by
  decide +kernel

theorem certs113_1014 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1014 = true := by
  decide +kernel

theorem certs113_1015 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1015 = true := by
  decide +kernel

end Collatz
