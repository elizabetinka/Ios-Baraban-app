//
//  ViewController.swift
//  udar
//
//  Created by Елизавета Кравченкова on 15.03.2022.
//

import UIKit




class ViewController: UIViewController {
    
    struct Question {
        var word: String
        var len: Int
        var righIndex: Int
    }
    
    @IBOutlet weak var CountLabel: UILabel!
    @IBOutlet weak var Bonus: UILabel!
    var ButMass : [UIButton] = []
    var kounter:Int = 1
    var ball:Int = 0
    var purpose:Int = 1
    var current: Int = 0
    var Questions=[Question(word: "прожорлива", len: 10, righIndex: 4),
         Question(word: "опошлить", len: 8, righIndex: 2),
         Question(word: "красивее", len: 8, righIndex: 4),
         Question(word: "торты", len: 5, righIndex: 1),
         Question(word: "щавель", len: 6, righIndex: 3),
         Question(word: "балуясь", len: 7, righIndex: 3),
         Question(word: "мусоропровод", len: 12, righIndex: 10),
         Question(word: "банты", len: 5, righIndex: 1),
         Question(word: "цепочка", len: 7, righIndex: 3),
         Question(word: "еретик", len: 6, righIndex: 4),
         Question(word: "дешевизна", len: 9, righIndex: 5),
         Question(word: "шарфы", len: 5, righIndex: 1),
         Question(word: "бороду", len: 6, righIndex: 1),
         Question(word: "диспансер", len: 9, righIndex: 7),
         Question(word: "конусов", len: 7, righIndex: 1),
         Question(word: "краны", len: 5, righIndex: 2),
         Question(word: "кремень", len: 7, righIndex: 4),
         Question(word: "кремня", len: 6, righIndex: 5),
         Question(word: "местностей", len: 10, righIndex: 1),
         Question(word: "ногтя", len: 5, righIndex: 1),
         Question(word: "черпать", len: 7, righIndex: 1),
         Question(word: "премировать", len: 11, righIndex: 8),
         Question(word: "почестей", len: 8, righIndex: 1),
         Question(word: "корысть", len: 7, righIndex: 3),
         Question(word: "электропровод", len: 13, righIndex: 9),
         Question(word: "оптовый", len: 7, righIndex: 3),
         Question(word: "лекторов", len: 8, righIndex: 1),
         Question(word: "сливовый", len: 8, righIndex: 2),
         Question(word: "накрениться", len: 11, righIndex: 6),
         Question(word: "кралась", len: 7, righIndex: 2),
         Question(word: "балованный", len: 10, righIndex: 3),
         Question(word: "молящий", len: 7, righIndex: 3),
         Question(word: "наживший", len: 8, righIndex: 3),
         Question(word: "нажитый", len: 7, righIndex: 1),
         Question(word: "согнутый", len: 8, righIndex: 1),
         Question(word: "добела", len: 6, righIndex: 5),
         Question(word: "завидно", len: 7, righIndex: 3),
         Question(word: "ждало", len: 5, righIndex: 2),
         Question(word: "феномен", len: 7, righIndex: 3),
         Question(word: "фетиш", len: 5, righIndex: 3)]
 
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        if kounter<=purpose{
            Bonus.text = "Баллы: "+"\(ball)"
            CountLabel.text = "\(kounter)"+"/"+"\(purpose)"
            for i in 0...6{
                let button=UIButton(frame: CGRect(x: 32+45*i, y: 295, width: 45, height: 45))
                view.addSubview(button)
                ButMass.append(button)
                button.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
                button.layer.cornerRadius = 11
                button.layer.masksToBounds=true
            }
            
            for i in 0...6{
                let button=UIButton(frame: CGRect(x: 32+45*i, y: 345, width: 45, height: 45))
                view.addSubview(button)
                ButMass.append(button)
                button.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
                button.layer.cornerRadius = 11
                button.layer.masksToBounds=true
            
            }
            
            
            let i = Int.random(in: 0..<Questions.count)
            current = i

            myButton (slovo: Questions[i].word, len: Questions[i].len, righIndex: Questions[i].righIndex, ButMass: ButMass)
        }
        
        else{
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let ENDViewController = storyboard.instantiateViewController(identifier: "ENDViewConroller") as?
                ENDViewController{
                ENDViewController.Getting = ball
                ENDViewController.purp = purpose
                show(ENDViewController, sender: nil)
        }
        
        }

        
    }

        
   
    
    
    
    

    func myButton(slovo:String,len:Int,righIndex:Int,ButMass:Array<UIButton>){
        for i in 0...ButMass.count-1{
                    if i<=len-1{
                        var s:String
                        s=" "
                        var ind:Character
                        ind = slovo[slovo.index(slovo.startIndex, offsetBy: i)]
                        s.append(ind)
                        
                        ButMass[i].isHidden=false
                        ButMass[i].isEnabled = true
                        ButMass[i].setTitle(s, for: .normal)
                       
                        if i==righIndex{
                            ButMass[i].addTarget(self, action: #selector(GoodClick), for: .touchDown)
                        }
                        else{
                            ButMass[i].addTarget(self, action: #selector(BadClick), for: .touchDown)
                        }
                        
                    }
                    else{
                        ButMass[i].isHidden=true
                        ButMass[i].isEnabled = false
                    }
                }
            }

        
            
        

    @objc func GoodClick(button:UIButton) {
        button.backgroundColor = #colorLiteral(red: 0.4500938654, green: 0.9813225865, blue: 0.4743030667, alpha: 1)
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(300)) { [self] in
            button.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button.isEnabled = false
            for i in 0...self.ButMass.count-1{
                self.ButMass[i].isHidden=true
                self.ButMass[i].isEnabled = false
            }
            Questions.remove(at: current)
            ButMass=[]
            kounter+=1
            ball+=1
            self.viewDidLoad()
        }
    }
        
    
    @objc func BadClick(button:UIButton) {
        button.backgroundColor = #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1)
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(300)) { [self] in
            button.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button.isEnabled = false
            for i in 0...self.ButMass.count-1{
                self.ButMass[i].isHidden=true
                self.ButMass[i].isEnabled = false
            }
            Questions.remove(at: current)
            ButMass=[]
            kounter+=1
            self.viewDidLoad()
        }

    }



    

}
