import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 512..515
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_512 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_512 = true := by
  decide +kernel

theorem certs113_513 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_513 = true := by
  decide +kernel

theorem certs113_514 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_514 = true := by
  decide +kernel

theorem certs113_515 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_515 = true := by
  decide +kernel

end Collatz
