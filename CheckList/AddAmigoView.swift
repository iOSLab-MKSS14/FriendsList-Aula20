//
//  AddAmigoView.swift
//  CheckList
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 09/08/25.
//

import SwiftUI

struct AddAmigoView: View {
	
	@Environment(\.dismiss) var dismiss
	
	@Binding var pessoas: [Pessoa]
	
	@State var nome: String = ""
	@State var idade: Int = 0
	@State var altura: Int = 0
	
	var body: some View {
		HStack {
			Spacer()
			
			Button {
				addAmigo()
			} label: {
				Text("Concluir")
			}
			.buttonStyle(.borderedProminent)
			.disabled(nome.isEmpty || idade == 0 ? true : false)
			
		}
		.padding()
		
		Form {
			TextField("Nome do seu novo amigo", text: $nome)
			
			Picker("Idade", selection: $idade) {
				ForEach(0..<120) { idade in
					Text("\(idade)")
				}
			}
			
			Picker("Altura em cm", selection: $altura) {
				ForEach(140..<250) { altura in
					Text("\(altura)").tag(altura)
				}
			}
			
		}
		.navigationTitle("Adicionar Amigo")
		
	}
	
	
	func addAmigo() {
		let novoAmigo = Pessoa(nome: nome, idade: idade, altura: Float(altura)/100)
		
		print(novoAmigo)
		
		pessoas.append(novoAmigo)
		
		dismiss()
	}
	
}

#Preview {
	AddAmigoView(pessoas: .constant([]))
}
