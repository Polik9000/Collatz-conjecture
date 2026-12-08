import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 76..79
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_76 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_76 = true := by
  decide +kernel

theorem certs113_77 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_77 = true := by
  decide +kernel

theorem certs113_78 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_78 = true := by
  decide +kernel

theorem certs113_79 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_79 = true := by
  decide +kernel

end Collatz
