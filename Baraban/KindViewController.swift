//
//  KindViewController.swift
//  udar
//
//  Created by Елизавета Кравченкова on 20.03.2022.
//

import UIKit

class KindViewController: UIViewController {

    @IBOutlet weak var TwentyWord: UIButton!
    @IBOutlet weak var TenWord: UIButton!
    @IBOutlet weak var ThirtyWord: UIButton!
    
    @IBAction func TenWord(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let ViewController = storyboard.instantiateViewController(identifier: "ViewController") as?
            ViewController{
            ViewController.purpose = 10
            show(ViewController, sender: nil)

    }
    }
    
    @IBAction func TwentyWord(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let ViewController = storyboard.instantiateViewController(identifier: "ViewController") as?
            ViewController{
            ViewController.purpose = 20
            show(ViewController, sender: nil)

    }
    }
    
    @IBAction func ThirtyWord(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let ViewController = storyboard.instantiateViewController(identifier: "ViewController") as?
            ViewController{
            ViewController.purpose = 30
            show(ViewController, sender: nil)

    }
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
