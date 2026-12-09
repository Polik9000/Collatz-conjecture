import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1100..1103
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1100 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1100 = true := by
  decide +kernel

theorem certs113_1101 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1101 = true := by
  decide +kernel

theorem certs113_1102 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1102 = true := by
  decide +kernel

theorem certs113_1103 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1103 = true := by
  decide +kernel

end Collatz
