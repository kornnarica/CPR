//
//  findAEDView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 21/1/2568 BE.
//

import SwiftUI

struct findAEDView: View {
    @Binding var showAED: Bool
    @State private var selectedText: String? // Store the selected button text
    @State private var navigate = false      // Control navigation

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                
                VStack {
                    VStack(spacing: 30) {
                        title
                        findBoth
                        HStack(spacing: 20) {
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
            .font(.system(size: 36))
            .bold()
            .foregroundColor(Color.colorBackground)
            .padding(.bottom, 20)
    }

    var findBoth: some View {
        Button(action: {
            navigateToPage(with: "Find AED and Person to do CPR")
        }) {
            Text("Find AED and Person to do CPR")
                .frame(maxWidth: .infinity, maxHeight: 100)
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(50)
        }
    }

    var findAED: some View {
        Button(action: {
            navigateToPage(with: "Find AED")
        }) {
            Text("Find AED")
                .frame(width: 120, height: 70)
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }

    var findPerson: some View {
        Button(action: {
            navigateToPage(with: "Find Person")
        }) {
            Text("Find Person")
                .frame(width: 120, height: 70)
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(12)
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
