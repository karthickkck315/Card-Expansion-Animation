//
//  ContentView.swift
//  Card Expansion Animation
//
//  Created by Karthick on 10/06/26.
//

import SwiftUI

struct ContentView: View {
    @Namespace private var animation
    @State private var expanded = false
    
    private let cardGradient = LinearGradient(
        colors: [
            Color(red: 0.18, green: 0.38, blue: 1.0),
            Color(red: 0.58, green: 0.22, blue: 0.98)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    var body: some View {
        ZStack {
            if expanded {
                VStack(spacing: 24) {

                    HStack(alignment: .center, spacing: 20) {

                        ZStack(alignment: .bottomTrailing) {
                            Circle()
                                .fill(.white.opacity(0.15))
                                .frame(width: 95, height: 95)

                            Image(systemName: "person.fill")
                                .font(.system(size: 44))
                                .foregroundStyle(.white)

                            Circle()
                                .fill(.green)
                                .frame(width: 18, height: 18)
                        }
                        .matchedGeometryEffect(id: "avatar", in: animation)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Karthick C")
                                .font(.system(size: 30, weight: .bold))
                                .foregroundStyle(.white)
                                .matchedGeometryEffect(id: "name", in: animation)

                            Label("iOS Developer", systemImage: "briefcase.fill")
                                .foregroundStyle(.white.opacity(0.85))
                                .matchedGeometryEffect(id: "subtitle", in: animation)

                            Label("Coimbatore, India", systemImage: "location.fill")
                                .foregroundStyle(.white.opacity(0.85))
                        }

                        Spacer()
                    }

                    HStack(spacing: 12) {
                        statCapsule(title: "4.8 Rating", icon: "star.fill")
                        statCapsule(title: "11+ Years", icon: "calendar")
                    }

                    Text("Experienced iOS developer with expertise in SwiftUI, UIKit, API integration and App Store deployment.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.leading)

                    HStack {
                        Text("View Full Profile")
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)

                        Spacer()

                        Image(systemName: "arrow.right")
                            .font(.title3)
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .background(.white.opacity(0.12))
                    .clipShape(Capsule())
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(cardGradient)
                .compositingGroup()
                .overlay(
                    RoundedRectangle(cornerRadius: 32)
                        .stroke(.white.opacity(0.15), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 32))
                .shadow(color: .clear, radius: 0)
                .matchedGeometryEffect(id: "card", in: animation)
                .transition(.asymmetric(insertion: .opacity.combined(with: .scale(scale: 0.98)), removal: .opacity))
            } else {
                HStack(spacing: 16) {

                    ZStack {
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: 70, height: 70)

                        Image(systemName: "person.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(.white)
                    }
                    .matchedGeometryEffect(id: "avatar", in: animation)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Karthick C")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .matchedGeometryEffect(id: "name", in: animation)

                        Text("Tap to view full profile")
                            .foregroundStyle(.white.opacity(0.8))
                            .matchedGeometryEffect(id: "subtitle", in: animation)
                    }

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.white)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .frame(height: 130)
                .background(cardGradient)
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .shadow(color: .clear, radius: 0)
                .matchedGeometryEffect(id: "card", in: animation)
                .transition(.asymmetric(insertion: .opacity, removal: .opacity.combined(with: .scale(scale: 0.98))))
            }
        }
        .background(
            LinearGradient(
                colors: [
//                    Color(red: 0.03, green: 0.04, blue: 0.08),
//                    .black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .animation(.spring(response: 0.7, dampingFraction: 0.92, blendDuration: 0.35), value: expanded)
        .padding()
        .onTapGesture {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.92, blendDuration: 0.35)) {
                expanded.toggle()
            }
        }
    }
    @ViewBuilder
    func statCapsule(title: String, icon: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.white.opacity(0.12))
        .clipShape(Capsule())
    }
}
