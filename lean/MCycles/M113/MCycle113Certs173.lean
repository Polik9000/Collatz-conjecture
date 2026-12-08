import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 688..691
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_688 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_688 = true := by
  decide +kernel

theorem certs113_689 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_689 = true := by
  decide +kernel

theorem certs113_690 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_690 = true := by
  decide +kernel

theorem certs113_691 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_691 = true := by
  decide +kernel

end Collatz
