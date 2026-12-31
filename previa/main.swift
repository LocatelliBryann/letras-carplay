import SwiftUI
import UIKit

func state(_ title: String, _ artist: String, _ current: String, _ next: String, _ lyrics: LyricsAvailability = .synced, instrumental: Bool = false, layout: CardStyle.Layout = .detailed) -> LyricsActivityAttributes.ContentState {
    var s = LyricsActivityAttributes.ContentState(title: title, artist: artist, current: current, next: next, lyrics: lyrics, seq: 0)
    s.instrumental = instrumental
    s.style.layout = layout
    return s
}
let samples = [
    state("Open Road Test", "Lyrics Dash", "Back to normal, back to steady", "Seconds ticking, are you ready"),
    state("Coração na Contramão", "Banda de Teste", "Não há distância que não dê pra encurtar", "Então segue a estrada", layout: .big),
    state("Um Título Bem Comprido Para Testar o Corte (Ao Vivo em Joinville)", "Artista Com Nome Longo e Convidado", "Uma linha bem longa para testar como a letra se ajusta quando não cabe direito na tela do carro", "E outra linha seguinte também comprida para conferir"),
    state("Coração na Contramão", "Banda de Teste", "Não há distância que não dê pra encurtar", "Então segue a estrada"),
    state("Curta", "Dupla", "Vai!", "Agora"),
    state("Instrumental no Meio", "Banda de Teste", "", "A próxima linha", instrumental: true),
    state("Sem Letra", "Banda de Teste", "Sem Letra", "No lyrics", .missing),
]
struct Sheet: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach([CGSize(width: 170, height: 170), CGSize(width: 240, height: 170)], id: \.width) { size in
                HStack(spacing: 12) {
                    ForEach(samples.indices, id: \.self) { i in
                        LyricsCard(state: samples[i], small: true, carPlayWidget: true)
                            .frame(width: size.width, height: size.height).clipShape(.rect(cornerRadius: 22))
                    }
                }
            }
            HStack(spacing: 12) {
                ForEach(samples.indices, id: \.self) { i in
                    LyricsCard(state: samples[i], small: true).frame(width: 240, height: 100).clipShape(.rect(cornerRadius: 22))
                }
            }
        }
        .padding(12).background(Color(white: 0.35))
    }
}
MainActor.assumeIsolated {
    let renderer = ImageRenderer(content: Sheet())
    renderer.scale = 1.4
    guard let data = renderer.uiImage?.pngData() else { print("sem imagem"); exit(1) }
    try! data.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
    print("ok", data.count)
}
