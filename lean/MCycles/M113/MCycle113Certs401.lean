import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1600..1603
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1600 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1600 = true := by
  decide +kernel

theorem certs113_1601 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1601 = true := by
  decide +kernel

theorem certs113_1602 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1602 = true := by
  decide +kernel

theorem certs113_1603 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1603 = true := by
  decide +kernel

end Collatz
