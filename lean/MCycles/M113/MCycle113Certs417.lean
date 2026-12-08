import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1664..1667
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1664 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1664 = true := by
  decide +kernel

theorem certs113_1665 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1665 = true := by
  decide +kernel

theorem certs113_1666 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1666 = true := by
  decide +kernel

theorem certs113_1667 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1667 = true := by
  decide +kernel

end Collatz
