//
//  Validators.swift
//  ProyectoTurismo
//
//  Created by DESIGN on 9/04/26.
//

import Foundation



enum ValidationError: String, Error {

  case emptyEmail = "El correo electrónico no puede estar vacío."

  case invalidEmail = "Ingrese un correo electrónico válido."

  case emptyPassword = "La contraseña no puede estar vacía."

  case weakPassword = "La contraseña debe tener al menos 8 caracteres, una mayúscula, un número y un carácter especial."

}



struct Validators {



  static func validateLogin(email: String, password: String) throws {

    let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

    let trimmedPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)



    guard !trimmedEmail.isEmpty else {

      throw ValidationError.emptyEmail

    }



    guard isValidEmail(trimmedEmail) else {

      throw ValidationError.invalidEmail

    }



    guard !trimmedPassword.isEmpty else {

      throw ValidationError.emptyPassword

    }



    guard isStrongPassword(trimmedPassword) else {

      throw ValidationError.weakPassword

    }

  }



  static func isValidEmail(_ email: String) -> Bool {

    let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"

    return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)

  }



  static func isStrongPassword(_ password: String) -> Bool {

    let passwordRegex = "^(?=.*[A-Z])(?=.*\\d)(?=.*[!@#$%^&*()_+\\-={}\\[\\]:;\"'<>,.?/]).{8,}$"

    return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)

  }

}
