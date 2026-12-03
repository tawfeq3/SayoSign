import SwiftUI

struct TermsAndCreditsView: View {
    var body: some View {
        List {
            Section("Credits") {
                Text("SayoSign by murk")
            }
            Section("Terms") {
                Text("Use this app only with your own certificates and devices.")
            }
        }
        .navigationTitle("Terms & Credits")
    }
}
