import SwiftUI

@available(iOS 17.0, *)
struct DiceRollerApp: View {
    @State private var diceValue = 1
    @State private var isRolling = false
    @State private var rollHistory: [Int] = []
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.blue.opacity(0.6),
                    Color.purple.opacity(0.6)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                Text("Dice Roller")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(radius: 2)
                
                    // Dice Display
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color.white)
                        .stroke(Color.black, lineWidth: 5)
                        .frame(width: 200, height: 200)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    DiceView(value: diceValue)
                }
                
                    // Roll Button
                Button(action: rollDice) {
                    Text(isRolling ? "Rolling..." : "Roll Dice")
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(width: 200, height: 60)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: isRolling
                                                   ? [Color.gray, Color.gray.opacity(0.8)]
                                                   : [Color.orange, Color.red]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(30)
                        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
                        .opacity(isRolling ? 0.6 : 1.0)
                }
                .disabled(isRolling)
                .scaleEffect(isRolling ? 0.95 : 1.0)
                .buttonStyle(.borderless)
                
                    // History Section
                if !rollHistory.isEmpty {
                    VStack(alignment: .center, spacing: 10) {
                        Text("Recent Rolls")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(rollHistory.indices.reversed(), id: \.self) { index in
                                    Text("\(rollHistory[index])")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.purple)
                                        .frame(width: 50, height: 50)
                                        .background(Color.white)
                                        .cornerRadius(10)
                                }
                            }
                            .padding(.horizontal)
                        }
                        Button("Reset", role: .destructive) {
                            resetDice()
                        }
                    }
                    .padding()
                }
                Spacer()
            }
            .padding()
        }
    }
    
    func rollDice() {
        isRolling = true
        
        var count = 0
        Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { timer in
            diceValue = Int.random(in: 1...6)
            count += 1
            
            if count >= 15 {
                timer.invalidate()
                isRolling = false
                rollHistory.append(diceValue)
                
                
            }
        }
    }
    
    func resetDice() {
        withAnimation {
            rollHistory.removeAll()
            diceValue = 1
        }
    }
}

struct DiceView: View {
    let value: Int
    
    var body: some View {
        ZStack {
            switch value {
                case 1:
                    DiceDot(x: 0, y: 0)
                case 2:
                    DiceDot(x: -40, y: -40)
                    DiceDot(x: 40, y: 40)
                case 3:
                    DiceDot(x: -40, y: -40)
                    DiceDot(x: 0, y: 0)
                    DiceDot(x: 40, y: 40)
                case 4:
                    DiceDot(x: -40, y: -40)
                    DiceDot(x: 40, y: -40)
                    DiceDot(x: -40, y: 40)
                    DiceDot(x: 40, y: 40)
                case 5:
                    DiceDot(x: -40, y: -40)
                    DiceDot(x: 40, y: -40)
                    DiceDot(x: 0, y: 0)
                    DiceDot(x: -40, y: 40)
                    DiceDot(x: 40, y: 40)
                case 6:
                    DiceDot(x: -40, y: -40)
                    DiceDot(x: 40, y: -40)
                    DiceDot(x: -40, y: 0)
                    DiceDot(x: 40, y: 0)
                    DiceDot(x: -40, y: 40)
                    DiceDot(x: 40, y: 40)
                default:
                    DiceDot(x: 0, y: 0)
            }
        }
    }
}

struct DiceDot: View {
    let x: CGFloat
    let y: CGFloat
    
    var body: some View {
        Circle()
            .fill(Color.black)
            .frame(width: 25, height: 25)
            .offset(x: x, y: y)
    }
}

#Preview {
    if #available(iOS 17.0, *) {
        DiceRollerApp()
    } else {
            // Fallback on earlier versions
    }
}
