import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1008..1011
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1008 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1008 = true := by
  decide +kernel

theorem certs113_1009 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1009 = true := by
  decide +kernel

theorem certs113_1010 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1010 = true := by
  decide +kernel

theorem certs113_1011 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1011 = true := by
  decide +kernel

end Collatz
