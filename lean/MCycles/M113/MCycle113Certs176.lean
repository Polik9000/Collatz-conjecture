import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 700..703
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_700 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_700 = true := by
  decide +kernel

theorem certs113_701 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_701 = true := by
  decide +kernel

theorem certs113_702 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_702 = true := by
  decide +kernel

theorem certs113_703 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_703 = true := by
  decide +kernel

end Collatz
