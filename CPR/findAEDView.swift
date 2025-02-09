//
//  findAEDView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 21/1/2568 BE.
//

import SwiftUI

struct findAEDView: View {
    @Binding var showAED: Bool
    @State private var selectedText: String?
    @State private var navigate = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                
                VStack {
                    VStack(spacing: 20) {
                        title
                        findBoth
                        HStack(spacing: 20){
                            findAED
                            findPerson
                        }
                    }
                    .padding(.horizontal, 40)
                    .padding(.vertical, 50)
                    .background(Color.color3)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: Color.colorBackground.opacity(0.4), radius: 15, x: 0, y: 10)
                    .padding(20)
                    
                    closePage
                }
                
                NavigationLink(
                    destination: NoInternetView(selectedText: selectedText ?? ""),
                    isActive: $navigate
                ) {
                    EmptyView()
                }
                .hidden()
            }
        }
    }
}

private extension findAEDView {
    var title: some View {
        Text("Find Assistance")
            .font(.custom("renner", size: 36))
            .bold()
            .foregroundColor(Color.colorBackground)
            .padding(.bottom, 20)
    }

    var findBoth: some View {
        Button(action: {
            navigateToPage(with: "Find an AED and a trained person to do CPR")
        }) {
            Text("Find an AED and a trained person to do CPR")
                .frame(maxWidth: .infinity, maxHeight: 100)
                .font(.custom("renner", size: 20))
                .background(Color.color1)
                .foregroundColor(Color.colorBackground)
                .cornerRadius(30)
        }
    }

    var findAED: some View {
        Button(action: {
            navigateToPage(with: "Locate an AED")
        }) {
            Text("Locate an AED")
                .frame(width: 150, height: 100)
                .font(.custom("renner", size: 18))
                .background(Color.color1)
                .foregroundColor(Color.colorBackground)
                .cornerRadius(30)
        }
    }

    var findPerson: some View {
        Button(action: {
            navigateToPage(with: "Find a CPR-trained person")
        }) {
            Text("Find a CPR-trained person")
                .frame(width: 150, height: 100)
                .font(.custom("renner", size: 18))
                .background(Color.color1)
                .foregroundColor(Color.colorBackground)
                .cornerRadius(30)
        }
    }

    var closePage: some View {
        Button {
            showAED = false
        } label: {
            Image(systemName: "xmark.circle")
                .resizable()
                .foregroundStyle(Color.color1)
                .frame(width: 80, height: 80)
                .bold()
        }
    }

    private func navigateToPage(with text: String) {
        selectedText = text
        navigate = true
    }
}

#Preview {
    findAEDView(showAED: .constant(true))
}
