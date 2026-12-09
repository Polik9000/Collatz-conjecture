import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1620..1623
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1620 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1620 = true := by
  decide +kernel

theorem certs113_1621 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1621 = true := by
  decide +kernel

theorem certs113_1622 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1622 = true := by
  decide +kernel

theorem certs113_1623 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1623 = true := by
  decide +kernel

end Collatz
