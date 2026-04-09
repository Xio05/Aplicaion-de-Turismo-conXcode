import UIKit



struct Place {

  let isAvailable: Bool

  let name: String

  let location: String

  let description: String

  let imageNames: [String]



  static func sampleData() -> [Place] {

    return [

      Place(

        isAvailable: true,

        name: "McWay Falls",

        location: "California, USA",

        description: "McWay Falls es una cascada ubicada en Big Sur, famosa por caer directamente hacia una cala costera. Es uno de los paisajes más reconocidos de California.",

        imageNames: ["waterfall", "photo.on.rectangle"]

      ),

      Place(

        isAvailable: false,

        name: "Muralla China",

        location: "China",

        description: "La Gran Muralla China es una antigua fortificación construida para proteger regiones del norte del imperio. Es uno de los monumentos más emblemáticos del mundo.",

        imageNames: ["building.columns.fill", "photo"]

      ),

      Place(

        isAvailable: true,

        name: "Torre Eiffel",

        location: "París, Francia",

        description: "La Torre Eiffel es una estructura metálica ubicada en París. Es uno de los destinos turísticos más visitados y un símbolo universal de Francia.",

        imageNames: ["tower", "sparkles"]

      ),

      Place(

        isAvailable: true,

        name: "Machu Picchu",

        location: "Cusco, Perú",

        description: "Machu Picchu es una ciudadela inca situada en los Andes peruanos. Destaca por su belleza natural, su valor histórico y su arquitectura.",

        imageNames: ["mountain.2.fill", "sun.max.fill"]

      ),

      Place(

        isAvailable: false,

        name: "Santorini",

        location: "Grecia",

        description: "Santorini es una isla griega conocida por sus casas blancas, techos azules y vistas espectaculares al mar Egeo.",

        imageNames: ["house.fill", "cloud.sun.fill"]

      )

    ]

  }

}
