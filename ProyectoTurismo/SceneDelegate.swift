//
//  SceneDelegate.swift
//  ProyectoTurismo
//
//  Created by DESIGN on 9/04/26.
//
import UIKit



class SceneDelegate: UIResponder, UIWindowSceneDelegate {

  var window: UIWindow?



  func scene(

    _ scene: UIScene,

    willConnectTo session: UISceneSession,

    options connectionOptions: UIScene.ConnectionOptions

  ) {

    guard let windowScene = (scene as? UIWindowScene) else { return }



    let window = UIWindow(windowScene: windowScene)

    let splashVC = SplashViewController()

    let navigationController = UINavigationController(rootViewController: splashVC)

    navigationController.navigationBar.prefersLargeTitles = false



    window.rootViewController = navigationController

    window.makeKeyAndVisible()

    self.window = window

  }

}
