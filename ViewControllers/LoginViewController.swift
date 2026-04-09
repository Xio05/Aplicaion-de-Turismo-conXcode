//
//  LoginViewController.swift
//  ProyectoTurismo
//
//  Created by DESIGN on 9/04/26.
//
import UIKit
final class LoginViewController: UIViewController {
  private let scrollView = UIScrollView()
  private let contentView = UIView()
  private let logoImageView: UIImageView = {
    let imageView = UIImageView()
    imageView.image = UIImage(systemName: "mappin.and.ellipse")
    imageView.tintColor = UIColor(red: 0.10, green: 0.70, blue: 0.93, alpha: 1.0)
    imageView.contentMode = .scaleAspectFit
    imageView.translatesAutoresizingMaskIntoConstraints = false
    return imageView
  }()
  private let emailLabel: UILabel = {
    let label = UILabel()
    label.text = "Correo"
    label.font = .boldSystemFont(ofSize: 18)
    label.translatesAutoresizingMaskIntoConstraints = false
    return label
  }()
  private let emailTextField: UITextField = {
    let textField = UITextField()
    textField.placeholder = "name@example.com"
    textField.borderStyle = .roundedRect
    textField.keyboardType = .emailAddress
    textField.autocapitalizationType = .none
    textField.autocorrectionType = .no
    textField.translatesAutoresizingMaskIntoConstraints = false
    return textField
  }()
  private let passwordLabel: UILabel = {

    let label = UILabel()

    label.text = "Contraseña"

    label.font = .boldSystemFont(ofSize: 18)

    label.translatesAutoresizingMaskIntoConstraints = false

    return label

  }()



  private let passwordTextField: UITextField = {

    let textField = UITextField()

    textField.placeholder = "********"

    textField.borderStyle = .roundedRect

    textField.isSecureTextEntry = true

    textField.autocorrectionType = .no

    textField.translatesAutoresizingMaskIntoConstraints = false

    return textField

  }()



  private let loginButton: UIButton = {

    let button = UIButton(type: .system)

    button.setTitle("INGRESAR", for: .normal)

    button.backgroundColor = UIColor(red: 0.10, green: 0.70, blue: 0.93, alpha: 1.0)

    button.setTitleColor(.white, for: .normal)

    button.titleLabel?.font = .boldSystemFont(ofSize: 20)

    button.layer.cornerRadius = 10

    button.translatesAutoresizingMaskIntoConstraints = false

    return button

  }()



  private let registerButton: UIButton = {

    let button = UIButton(type: .system)

    button.setTitle("REGISTRAR", for: .normal)

    button.backgroundColor = UIColor(red: 0.00, green: 0.45, blue: 0.85, alpha: 1.0)

    button.setTitleColor(.white, for: .normal)

    button.titleLabel?.font = .boldSystemFont(ofSize: 20)

    button.layer.cornerRadius = 10

    button.translatesAutoresizingMaskIntoConstraints = false

    return button

  }()



  override func viewDidLoad() {

    super.viewDidLoad()

    setupUI()

    setupActions()

    setupKeyboardDismiss()

  }



  private func setupUI() {

    view.backgroundColor = .systemBackground

    title = "Login"

    navigationController?.setNavigationBarHidden(false, animated: false)



    scrollView.translatesAutoresizingMaskIntoConstraints = false

    contentView.translatesAutoresizingMaskIntoConstraints = false



    view.addSubview(scrollView)

    scrollView.addSubview(contentView)



    contentView.addSubview(logoImageView)

    contentView.addSubview(emailLabel)

    contentView.addSubview(emailTextField)

    contentView.addSubview(passwordLabel)

    contentView.addSubview(passwordTextField)

    contentView.addSubview(loginButton)

    contentView.addSubview(registerButton)



    NSLayoutConstraint.activate([

      scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),

      scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

      scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

      scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),



      contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),

      contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),

      contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),

      contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),

      contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),



      logoImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 40),

      logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

      logoImageView.widthAnchor.constraint(equalToConstant: 120),

      logoImageView.heightAnchor.constraint(equalToConstant: 120),



      emailLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 40),

      emailLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),



      emailTextField.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 8),

      emailTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),

      emailTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

      emailTextField.heightAnchor.constraint(equalToConstant: 50),



      passwordLabel.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 24),

      passwordLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),



      passwordTextField.topAnchor.constraint(equalTo: passwordLabel.bottomAnchor, constant: 8),

      passwordTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),

      passwordTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

      passwordTextField.heightAnchor.constraint(equalToConstant: 50),



      loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 40),

      loginButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),

      loginButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

      loginButton.heightAnchor.constraint(equalToConstant: 52),



      registerButton.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 20),

      registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),

      registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

      registerButton.heightAnchor.constraint(equalToConstant: 52),

      registerButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40)

    ])

  }



  private func setupActions() {

    loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

    registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)

  }



  private func setupKeyboardDismiss() {

    let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing))

    tap.cancelsTouchesInView = false

    view.addGestureRecognizer(tap)

  }



  @objc private func loginTapped() {

    let email = emailTextField.text ?? ""

    let password = passwordTextField.text ?? ""



    do {

      try Validators.validateLogin(email: email, password: password)

      goToPlacesList()

    } catch let error as ValidationError {

      showAlert(title: "Error de validación", message: error.rawValue)

    } catch {

      showAlert(title: "Error", message: "Ocurrió un error inesperado.")

    }

  }



  @objc private func registerTapped() {

    showAlert(

      title: "Registro",

      message: "Botón Registrar presionado. En esta evaluación puede usarse para mostrar una alerta o extender la funcionalidad."

    )

  }



  private func goToPlacesList() {

    let placesVC = PlacesListViewController()

    navigationController?.pushViewController(placesVC, animated: true)

  }



  private func showAlert(title: String, message: String) {

    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)

    alert.addAction(UIAlertAction(title: "Aceptar", style: .default))

    present(alert, animated: true)

  }

}
