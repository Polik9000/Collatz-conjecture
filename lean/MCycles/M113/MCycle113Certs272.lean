import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1084..1087
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1084 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1084 = true := by
  decide +kernel

theorem certs113_1085 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1085 = true := by
  decide +kernel

theorem certs113_1086 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1086 = true := by
  decide +kernel

theorem certs113_1087 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1087 = true := by
  decide +kernel

end Collatz
