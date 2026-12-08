import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1812..1815
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1812 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1812 = true := by
  decide +kernel

theorem certs113_1813 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1813 = true := by
  decide +kernel

theorem certs113_1814 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1814 = true := by
  decide +kernel

theorem certs113_1815 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1815 = true := by
  decide +kernel

end Collatz
