//
//  ContentView.swift
//  CheckList
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 09/08/25.
//

import SwiftUI

struct ContentView: View {
	
	@State var pessoas: [Pessoa] = []
	
	@State var deletarAlertIsPresented: Bool = false
	@State var nenhumAmigoAlertIsPresented: Bool = false
	
	var body: some View {
		NavigationStack {
			
			List {
				ForEach(pessoas) { pessoa in
					HStack {
						VStack(alignment: .leading) {
							Text(pessoa.nome)
								.font(.title2)
							Text("\(pessoa.idade) anos")
						}
						Spacer()
						Text("\(pessoa.altura, specifier: "%.2f")m")
					}
				}.onDelete { indexSet in
					pessoas.remove(atOffsets: indexSet)
				}
			}
			
			.navigationTitle("Amigos")
			
			.toolbar {
				
				ToolbarItem(placement: .topBarTrailing) {
					Button(role: .destructive) {
						if pessoas.isEmpty {
							nenhumAmigoAlertIsPresented.toggle()
						} else {
							deletarAlertIsPresented.toggle()
						}
					} label: {
						Image(systemName: "trash.circle")
							.foregroundStyle(.red)
							.font(.title2)
					}
					.alert("Tem certeza que deseja deletar todos os amigos?", isPresented: $deletarAlertIsPresented) {
						
						Button("Sim, deletar \(pessoas.count) amigo(s)", role: .destructive, action: deletarTodos)
						
					} message: {
						Text("Esta ação não pode ser revertida!")
					}
					.alert("Sem amigos para deletar!", isPresented: $nenhumAmigoAlertIsPresented) {
						Button("Ok", action: { })
					}
				}
				
				ToolbarItem(placement: .topBarTrailing) {
					NavigationLink {
						AddAmigoView(pessoas: $pessoas)
					} label: {
						Image(systemName: "plus.circle")
							.font(.title2)
					}
				}
				
			}
		}
	}
	
	func deletarTodos() {
		pessoas = []
	}
	
}

#Preview {
	ContentView()
}

struct Pessoa: Identifiable {
	let id: UUID = UUID()
	
	let nome: String
	let idade: Int
	let altura: Float
}
