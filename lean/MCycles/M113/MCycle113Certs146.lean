import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 580..583
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_580 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_580 = true := by
  decide +kernel

theorem certs113_581 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_581 = true := by
  decide +kernel

theorem certs113_582 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_582 = true := by
  decide +kernel

theorem certs113_583 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_583 = true := by
  decide +kernel

end Collatz
