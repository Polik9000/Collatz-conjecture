import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1072..1075
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1072 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1072 = true := by
  decide +kernel

theorem certs113_1073 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1073 = true := by
  decide +kernel

theorem certs113_1074 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1074 = true := by
  decide +kernel

theorem certs113_1075 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1075 = true := by
  decide +kernel

end Collatz
