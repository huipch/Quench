import Foundation
import QuenchSafety

@main
enum QuenchWatchdogMain {
    static func main() {
        exit(ProcessGuardianService.run())
    }
}
