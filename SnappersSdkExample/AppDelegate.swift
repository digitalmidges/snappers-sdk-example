//
//  AppDelegate.swift
//  YnetSnappers
//
//  Created by Eitan on 26/03/2021.
//

import UIKit
import Snappers
import FirebaseMessaging
import FirebaseCore
import FBSDKCoreKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate, MessagingDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
 

        //  Override point for customization after application launch..
        
//        let snappersConfig = SnappersConfiguration(affiliateCode: "cha14", affiliateSecret: "93FWn9ijPeVclL5Fc54pygAA", allowSnappersdismissal: false, snappersTermsUrl: "http://snappers.tv/terms"
//                                                   ,disableLoginPageDismissal: true)
//        
 
        
        let snappersConfig = SnappersConfiguration(affiliateCode: "cha14",
                                                   affiliateSecret: "93FWn9ijPeVclL5Fc54pygAA",
                                                   allowSnappersdismissal: false,
                                                   snappersTermsUrl: "https://www.snappers.tv/termsch14",
                                                   disableLoginPageDismissal: true,
                                                   customerSupportEmail: "hafaka@now14.co.il",
                                                   tutorialVideoUrl:"https://youtu.be/ByKd2_6Qm_Q"
        )


        SnappersSDK.configure(configuration: snappersConfig, application: application, launchOptions: launchOptions) { error  in
                guard error == nil else {
                    print("Error configuring snappers", error!)
                    return
                }
                print("Snappers configured successfully")
          }
        
        UNUserNotificationCenter.current().delegate = self
    
        
        return true
    }

    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("Hostapp token: " + fcmToken!)
    }
    
    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

func application(application: UIApplication,
                 didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
  Messaging.messaging().apnsToken = deviceToken
        
}

func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
   
    SnappersSDK.open(app: app, url: url, options: options)
    ApplicationDelegate.shared.application(
                app,
                open: url,
                sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
                annotation: options[UIApplication.OpenURLOptionsKey.annotation]
            )
    
    return true

}

extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.badge, .banner, .sound]);
    }
}
