//
//  CharactersListView.swift
//  RickAndMortyApp
//
//  Created by Oscar Brito on 6/14/26.
//

import SwiftUI

struct CharactersListView: View {

    @StateObject private var viewModel: CharactersViewModel = CharactersViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.errorMessage.isEmpty == false {
                    Text(viewModel.errorMessage)
                        .foregroundStyle(.red)
                        .padding(.horizontal)
                }

                List {
                    ForEach(viewModel.characters) { character in
                        NavigationLink {
                            CharacterDetailView(character: character)
                        } label: {
                            HStack(spacing: 12) {
                                VStack(alignment: .leading) {
                                    Text(character.name)
                                        .font(.headline)

                                    Text(character.gender + " • " + character.species)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)

                                    Text(character.status)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                if let url: URL = URL(string: character.image) {
                                    AsyncImage(url: url) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 56, height: 56)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }

                    if viewModel.canLoadMore() == true {
                        HStack {
                            Spacer()

                            if viewModel.isLoading == true {
                                ProgressView()
                            } else {
                                Button("Load More") {
                                    Task {
                                        await viewModel.loadNextPage()
                                    }
                                }
                            }

                            Spacer()
                        }
                    }
                }

                if viewModel.isLoading == true && viewModel.characters.isEmpty == true {
                    ProgressView("Loading...")
                        .padding()
                }
            }
            .navigationTitle("Characters")
            .searchable(text: $viewModel.searchText, prompt: "Search by name")
            .onSubmit(of: .search) {
                Task {
                    await viewModel.loadFirstPage()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Search") {
                        Task {
                            await viewModel.loadFirstPage()
                        }
                    }
                }
            }
            .onAppear {
                if viewModel.characters.isEmpty == true {
                    Task {
                        await viewModel.loadFirstPage()
                    }
                }
            }
        }
    }
}
