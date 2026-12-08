import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1064..1067
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1064 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1064 = true := by
  decide +kernel

theorem certs113_1065 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1065 = true := by
  decide +kernel

theorem certs113_1066 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1066 = true := by
  decide +kernel

theorem certs113_1067 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1067 = true := by
  decide +kernel

end Collatz
