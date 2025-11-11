import SwiftUI


struct Movie: Identifiable {
    let id: String
    let name: String
    let year: Int
    let description: String
    let url_image: String
}


struct MovieCard: View {
    let movie: Movie
    let onDelete: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
        
            AsyncImage(url: URL(string: movie.url_image)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 80, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } placeholder: {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 80, height: 120)
                    .overlay(
                        ProgressView()
                    )
            }
            
        
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    Text(movie.name)
                        .font(.headline)
                        .fontWeight(.bold)
                    
                    Text("(\(movie.year))")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
         
                Text(movie.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
                
                Spacer()
                
           
                Button(action: onDelete) {
                    HStack {
                        Image(systemName: "trash")
                        Text("Deletar")
                    }
                    .font(.caption)
                    .foregroundColor(.red)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}


struct CreateMovie: View {
    @Environment(\.dismiss) var dismiss
    @Binding var movieList: [Movie]
    
    @State private var name = ""
    @State private var year = ""
    @State private var description = ""
    @State private var url_image = ""
    
    var body: some View {
        Form {
            Section(header: Text("Informações do Filme")) {
                TextField("Nome", text: $name)
                TextField("Ano", text: $year)
                    .keyboardType(.numberPad)
                TextField("URL da Imagem", text: $url_image)
                    .keyboardType(.URL)
                    .autocapitalization(.none)
            }
            
            Section(header: Text("Descrição")) {
                TextEditor(text: $description)
                    .frame(height: 100)
            }
            
            Section {
                Button(action: addMovie) {
                    HStack {
                        Spacer()
                        Text("Adicionar Filme")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
                .disabled(name.isEmpty || year.isEmpty || description.isEmpty || url_image.isEmpty)
            }
        }
        .navigationTitle("Novo Filme")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func addMovie() {
        guard let yearInt = Int(year) else { return }
        
        let newMovie = Movie(
            id: UUID().uuidString,
            name: name,
            year: yearInt,
            description: description,
            url_image: url_image
        )
        
        movieList.append(newMovie)
        dismiss()
    }
}


struct MovieList: View {
    @State private var movieList: [Movie] = [
        Movie(
            id: "1",
            name: "The Shawshank Redemption",
            year: 1994,
            description: "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.",
            url_image: "https://m.media-amazon.com/images/M/MV5BMDAyY2FhYjctNDc5OS00MDNlLThiMGUtY2UxYWVkNGY2ZjljXkEyXkFqcGc@._V1_.jpg"
        ),
        Movie(
            id: "2",
            name: "The Godfather",
            year: 1972,
            description: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.",
            url_image: "https://m.media-amazon.com/images/M/MV5BYTJkNGQyZDgtZDQ0NC00MDM0LWEzZWQtYzUzZDEwMDljZWNjXkEyXkFqcGc@._V1_.jpg"
        ),
        Movie(
            id: "3",
            name: "The Dark Knight",
            year: 2008,
            description: "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests.",
            url_image: "https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg"
        ),
        Movie(
            id: "4",
            name: "Pulp Fiction",
            year: 1994,
            description: "The lives of two mob hitmen, a boxer, a gangster and his wife intertwine in four tales of violence and redemption.",
            url_image: "https://m.media-amazon.com/images/M/MV5BYTViYTE3ZGQtNDBlMC00ZTAyLTkyODMtZGRiZDg0MjA2YThkXkEyXkFqcGc@._V1_.jpg"
        ),
        Movie(
            id: "5",
            name: "Forrest Gump",
            year: 1994,
            description: "The history of the United States from the 1950s to the '70s unfolds from the perspective of an Alabama man with an IQ of 75.",
            url_image: "https://m.media-amazon.com/images/M/MV5BNDYwNzVjMTItZmU5YS00YjQ5LTljYjgtMjY2NDVmYWMyNWFmXkEyXkFqcGc@._V1_.jpg"
        )
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(movieList) { movie in
                        MovieCard(movie: movie) {
                            deleteMovie(movie)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Filmes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: CreateMovie(movieList: $movieList)) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    func deleteMovie(_ movie: Movie) {
        movieList.removeAll { $0.id == movie.id }
    }
}


struct ContentView: View {
    var body: some View {
        MovieList()
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
