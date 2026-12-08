import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1732..1735
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1732 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1732 = true := by
  decide +kernel

theorem certs113_1733 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1733 = true := by
  decide +kernel

theorem certs113_1734 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1734 = true := by
  decide +kernel

theorem certs113_1735 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1735 = true := by
  decide +kernel

end Collatz
