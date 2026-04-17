//
//  ProfileView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 07/05/2025.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject var homeViewModel = HomeViewModel()
    @State private var editProfileSheet:Bool = false
    @State private var isEditedMode: Bool = false
    @State private var showingAlert: Bool = false
    @State private var showingSheet: Bool = false
    @State private var text: String = ""
    @State private var showingAlertUserName: Bool = false
    
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                VStack(alignment: .leading) {
                    //MARK: - Header
                    List {
                        Section {
                            HStack(spacing: 20) {
                                //MARK: - Profile Image
                                profileImageView()
                                
                                //MARK: - UserName & Email
                               usernameView()
                                .sheet(isPresented: $showingSheet) {
                                    Text(!isEditedMode ? "Save" : "")
                                        .presentationDetents([.height(40)])
                                }
                            }
                        }
                    
                    //MARK: - Section
                        Section {
                            ProfileRowView(name: "Favourites", systemImage: "heart", isLogOut: false, logOutColor: .white, backgroundColor: .pink)
                            ProfileRowView(name: "Downloads", systemImage: "square.and.arrow.down", isLogOut: false, logOutColor: .white, backgroundColor: .orange)
                        }
                        Section {
                            ProfileRowView(name: "Languages", systemImage: "globe", isLogOut: false, logOutColor: .white, backgroundColor: .blue)
                            ProfileRowView(name: "Location", systemImage: "location.fill", isLogOut: false, logOutColor: .white, backgroundColor: .green)
                            ProfileRowView(name: "Subscriptions", systemImage: "play.square.stack.fill", isLogOut: false, logOutColor: .white, backgroundColor: .red)
                            ProfileRowView(name: "Display", systemImage: "display", isLogOut: false, logOutColor: .white, backgroundColor: .purple)
                        }
                        Section {
                            ProfileRowView(name: "Clear cache", systemImage: "trash", isLogOut: false, logOutColor: .white, backgroundColor: .brown)
                            ProfileRowView(name: "Clear history", systemImage: "timer", isLogOut: false, logOutColor: .white, backgroundColor: .cyan)
                        }
                    }
                    .listStyle(.automatic)
                    
                    //MARK: - Log Out Button
                    logOutButtonView()
                }
                .navigationTitle("Settings")
                .searchable(text: $text, prompt: "Search")
                .navigationBarTitleDisplayMode(.automatic)
                .onChange(of: homeViewModel.photoItem) {
                    homeViewModel.fetchPhotos()
                }
            }
        }
    }
    
    @ViewBuilder
    private func profileImageView() -> some View {
        ZStack(alignment: .bottomTrailing) {
            if homeViewModel.selectedImage != nil {
                ZStack {
                    homeViewModel.selectedImage!
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 45, height: 45)
                        .clipShape(Circle())
                        .background(
                            Circle()
                                .stroke()
                                .frame(width: 46, height: 46)
                    )
                }
            } else {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 45, height: 45)
                
            }
            
            if isEditedMode {
                PhotosPicker(selection: $homeViewModel.photoItem, maxSelectionCount: 1 ,matching: .images) {
                    ZStack {
                        Circle()
                            .frame(width: 22, height: 22)
                            .foregroundStyle(.black)
                        
                        Image(systemName: "camera.circle.fill")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundStyle(.white)
                    }
                    .offset(x: 5, y: 2)
                }
                .buttonStyle(.plain)
            }
        }
        .aspectRatio(contentMode: .fill)
        .frame(width: 45, height: 45)
    }
    @ViewBuilder
    private func usernameView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                if isEditedMode {
                    TextField("Name", text: $authViewModel.userName)
                        .textFieldStyle(.plain)
                        .font(.title3)
                } else {
                    Text(authViewModel.userName)
                        .font(.title2)
                        .bold()
                        .frame(height: 28)
                        .padding(.trailing, 94)
                }
                Spacer()
                Button {
                    isEditedMode.toggle()
                    if isEditedMode == false {
                        showingSheet.toggle()
                        if authViewModel.userName.isEmpty {
                            showingAlertUserName = true
                        }
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        showingSheet = false
                    }
                } label: {
//                    Text(isEditedMode ? "Save" : "Edit")
                    Image(systemName: isEditedMode ? "ellipsis.circle" : "ellipsis.circle.fill")
                        .resizable()
                        .frame(width: 22, height: 22)
                    
                }
                .disabled(isEditedMode == true && authViewModel.userName.isEmpty)
                .buttonStyle(.plain)
                .tint(.white)
            }
            if authViewModel.email.isEmpty {
                Text("example@gmail.com")
                    .tint(.white)
                    .padding(.bottom, 8)
            } else {
                Text(authViewModel.email)
            }
        }
    }
    @ViewBuilder
    private func logOutButtonView() -> some View {
        HStack {
            Spacer()
            Button {
                showingAlert = true
            } label: {
                if authViewModel.isLoading {
                    ProgressView()
                } else {
                      Text("Log Out")
                        .foregroundStyle(.red)
                }
            }
            .accessibilityLabel("Log Out")
            .alert("Are you sure you want to log out ?", isPresented: $showingAlert, actions: {
                Button("Log Out", role: .destructive) {
                    authViewModel.logout()
                }
                Button("Cancel", role: .cancel) {
                    
                }
            })
            .buttonStyle(.bordered)
            Spacer()
        }

    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthViewModel())
}
