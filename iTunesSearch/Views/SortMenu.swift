import SwiftUI

struct SortMenu: View {
    let store: SearchStore
    var body: some View{
        Menu{
            ForEach(SortOption.allCases) {option in
                Button{
                    store.intentSort(by: option)
                }label:{
                    if store.sortOption == option {
                        Label(option.rawValue, systemImage: "checkmark")
                    }else{
                        Text(option.rawValue)
                    }
                }
            }
        }label: {
            Label("Ordenar", systemImage: "arrow.up.arrow.down")
        }
        .disabled(store.hasResults == false)
    }
}
