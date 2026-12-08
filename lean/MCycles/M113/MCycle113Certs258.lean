import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1028..1031
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1028 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1028 = true := by
  decide +kernel

theorem certs113_1029 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1029 = true := by
  decide +kernel

theorem certs113_1030 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1030 = true := by
  decide +kernel

theorem certs113_1031 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1031 = true := by
  decide +kernel

end Collatz
