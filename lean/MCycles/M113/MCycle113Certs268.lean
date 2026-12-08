import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1068..1071
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1068 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1068 = true := by
  decide +kernel

theorem certs113_1069 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1069 = true := by
  decide +kernel

theorem certs113_1070 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1070 = true := by
  decide +kernel

theorem certs113_1071 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1071 = true := by
  decide +kernel

end Collatz
