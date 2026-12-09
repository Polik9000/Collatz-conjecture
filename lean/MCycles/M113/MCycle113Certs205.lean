import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 816..819
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_816 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_816 = true := by
  decide +kernel

theorem certs113_817 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_817 = true := by
  decide +kernel

theorem certs113_818 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_818 = true := by
  decide +kernel

theorem certs113_819 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_819 = true := by
  decide +kernel

end Collatz
