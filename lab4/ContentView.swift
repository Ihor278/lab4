import SwiftUI

struct ContentView: View {
    
    @State private var userName: String = "Луців Ігор"
    @State private var userFeedback: String = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // --- ZStack ---
                ZStack {
                    Image(systemName: "swift")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 150)
                        .foregroundColor(.blue)
                        .opacity(0.4)
                        .blur(radius: 2.0)
                    
                    Text("Мій Профіль")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.black)
                }
                
                // --- Image ---
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 120, height: 120)
                    .foregroundColor(Color.gray)
                    .padding(.top, 10)

                // --- VStack (для імені та біо) ---
                VStack(alignment: .center) {
                    Text(userName)
                        .font(.title)
                        .fontWeight(.medium)
                    
                    Text("Студент групи ІПЗС-21")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 10)

                // --- HStack (для статистики) ---
                HStack(spacing: 30) {
                    VStack {
                        Text("3")
                            .font(.headline)
                        Text("Курс")
                            .font(.caption)
                    }
                    
                    VStack {
                        Text("15")
                            .font(.headline)
                        Text("Проектів")
                            .font(.caption)
                    }
                    
                    VStack {
                        Text("5")
                            .font(.headline)
                        Text("Навички")
                            .font(.caption)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal, 20)

                
                // --- TextField (для форми) ---
                VStack(alignment: .leading) {
                    Text("Змінити ім'я:")
                        .font(.headline)
                    
                    TextField("Введіть нове ім'я", text: $userName)
                        .padding(8)
                        .background(Color.white)
                        .border(Color.gray.opacity(0.5))
                        .cornerRadius(5)

                    Text("Відгук про додаток:")
                        .font(.headline)
                        .padding(.top, 10)
                    
                    TextField("Напишіть щось...", text: $userFeedback)
                        .padding(8)
                        .background(Color.white)
                        .border(Color.gray.opacity(0.5))
                        .cornerRadius(5)
                }
                .padding(.horizontal, 25)
                
                Spacer()
                
            }
            .padding(.vertical, 15)
        }
        .background(Color(white: 0.95).edgesIgnoringSafeArea(.all))
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
