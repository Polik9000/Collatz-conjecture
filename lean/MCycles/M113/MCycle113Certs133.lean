import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 528..531
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_528 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_528 = true := by
  decide +kernel

theorem certs113_529 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_529 = true := by
  decide +kernel

theorem certs113_530 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_530 = true := by
  decide +kernel

theorem certs113_531 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_531 = true := by
  decide +kernel

end Collatz
