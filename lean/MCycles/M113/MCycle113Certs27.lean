import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 104..107
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_104 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_104 = true := by
  decide +kernel

theorem certs113_105 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_105 = true := by
  decide +kernel

theorem certs113_106 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_106 = true := by
  decide +kernel

theorem certs113_107 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_107 = true := by
  decide +kernel

end Collatz
