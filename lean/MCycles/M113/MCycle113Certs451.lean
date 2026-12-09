import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1800..1803
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1800 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1800 = true := by
  decide +kernel

theorem certs113_1801 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1801 = true := by
  decide +kernel

theorem certs113_1802 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1802 = true := by
  decide +kernel

theorem certs113_1803 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1803 = true := by
  decide +kernel

end Collatz
