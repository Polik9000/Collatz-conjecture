import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 724..727
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_724 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_724 = true := by
  decide +kernel

theorem certs113_725 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_725 = true := by
  decide +kernel

theorem certs113_726 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_726 = true := by
  decide +kernel

theorem certs113_727 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_727 = true := by
  decide +kernel

end Collatz
