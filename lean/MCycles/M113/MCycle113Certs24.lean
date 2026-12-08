import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 92..95
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_92 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_92 = true := by
  decide +kernel

theorem certs113_93 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_93 = true := by
  decide +kernel

theorem certs113_94 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_94 = true := by
  decide +kernel

theorem certs113_95 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_95 = true := by
  decide +kernel

end Collatz
