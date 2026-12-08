import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1032..1035
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1032 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1032 = true := by
  decide +kernel

theorem certs113_1033 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1033 = true := by
  decide +kernel

theorem certs113_1034 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1034 = true := by
  decide +kernel

theorem certs113_1035 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1035 = true := by
  decide +kernel

end Collatz
