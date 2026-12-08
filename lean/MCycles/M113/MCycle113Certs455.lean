import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1816..1819
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1816 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1816 = true := by
  decide +kernel

theorem certs113_1817 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1817 = true := by
  decide +kernel

theorem certs113_1818 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1818 = true := by
  decide +kernel

theorem certs113_1819 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1819 = true := by
  decide +kernel

end Collatz
