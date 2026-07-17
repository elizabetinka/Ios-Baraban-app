//
//  ENDViewController.swift
//  udar
//
//  Created by Елизавета Кравченкова on 19.03.2022.
//

import UIKit

class ENDViewController: UIViewController {
    @IBOutlet weak var EndLable: UILabel!
    var Getting:Int=0
    var purp:Int=0
    override func viewDidLoad() {
        super.viewDidLoad()
        EndLable.text = "\(Getting)"+"/"+"\(purp)"
    }
}
