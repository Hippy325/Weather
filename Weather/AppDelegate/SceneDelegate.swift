//
//  SceneDelegate.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import UIKit
import DITranquillity

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    let container = DIContainer()

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        DITranquility.load(container: container)
        guard let scene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: scene)
        window?.makeKeyAndVisible()
        let mainAssembly: IMainViewControllerAssembly = container.resolve()
        window?.rootViewController = mainAssembly.assembly()
    }
}

