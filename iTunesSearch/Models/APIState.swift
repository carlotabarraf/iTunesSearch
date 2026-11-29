import Foundation

enum APIState: Equatable {
    case idle
    case loading
    case loaded([Track])
    case empty
    case error(String)
}
