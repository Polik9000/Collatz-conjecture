import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1780..1783
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1780 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1780 = true := by
  decide +kernel

theorem certs113_1781 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1781 = true := by
  decide +kernel

theorem certs113_1782 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1782 = true := by
  decide +kernel

theorem certs113_1783 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1783 = true := by
  decide +kernel

end Collatz
