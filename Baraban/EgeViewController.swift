//
//  EgeViewController.swift
//  udar
//
//  Created by Елизавета Кравченкова on 20.03.2022.
//

import UIKit

class EgeViewController: UIViewController {
    

    var ButMass : [UIButton] = []
    var kounter:Int = 1
    var ball:Int = 0
    var purpose:Int = 10
    var WrongId:Int = 0
    var GoodId1:Int = 0
    var GoodId2:Int = 0
    var GoodId3:Int = 0
    var curret=0
    
    struct Word{
        var WordText:String = ""
        var GoodOrBad:Bool = false
    }
    
    var GoodWords: [Word] = []
    var BadWords: [Word] = []


//     var GoodWords : [Word] = [Word(WordText: "красИвее", GoodOrBad: true),
//          Word(WordText: "нОгтя", GoodOrBad: true),
//          Word(WordText: "танцОвщица", GoodOrBad: true),
//          Word(WordText: "Искра", GoodOrBad: true),
//          Word(WordText: "укрепИшься", GoodOrBad: true),
//          Word(WordText: "обеспЕчение", GoodOrBad: true),
//          Word(WordText: "облегчИт", GoodOrBad: true),
//          Word(WordText: "вЕрба", GoodOrBad: true),
//          Word(WordText: "гналА", GoodOrBad: true),
//          Word(WordText: "цепОчка", GoodOrBad: true),
//          
//          Word(WordText: "каталОг", GoodOrBad: true),
//          Word(WordText: "принУдить", GoodOrBad: true),
//          Word(WordText: "директорОв", GoodOrBad: true),
//          Word(WordText: "клАла", GoodOrBad: true),
//          Word(WordText: "вернА", GoodOrBad: true),
//          Word(WordText: "дремОта", GoodOrBad: true),
//          Word(WordText: "закУпорить", GoodOrBad: true),
//          Word(WordText: "лЕкторов", GoodOrBad: true),
//          Word(WordText: "грУшевый", GoodOrBad: true),
//          Word(WordText: "начатА", GoodOrBad: true),
//          Word(WordText: "опломбировАть", GoodOrBad: true),
//          Word(WordText: "бАнты", GoodOrBad: true),
//          Word(WordText: "украИнский", GoodOrBad: true),
//          Word(WordText: "чЕрпать", GoodOrBad: true),
//          Word(WordText: "добелА", GoodOrBad: true),
//          Word(WordText: "предпринЯв", GoodOrBad: true),
//          Word(WordText: "мозаИчный", GoodOrBad: true),
//          Word(WordText: "срЕдства", GoodOrBad: true)]
//
//
//    var BadWords:[Word] = [Word(WordText: "звОнишь", GoodOrBad: false),
//          Word(WordText: "бАловать", GoodOrBad: false),
//          Word(WordText: "тортЫ", GoodOrBad: false),
//          Word(WordText: "обОдрить", GoodOrBad: false),
//          Word(WordText: "кралАсь", GoodOrBad: false),
//          Word(WordText: "шарфЫ", GoodOrBad: false),
//          Word(WordText: "отклЮченнный", GoodOrBad: false),
//          Word(WordText: "углУбить", GoodOrBad: false),
//          Word(WordText: "диспАнсер", GoodOrBad: false),
//          Word(WordText: "местностЕй", GoodOrBad: false),
//          Word(WordText: "опошлИть", GoodOrBad: false),
//          Word(WordText: "лгАла", GoodOrBad: false),
//          Word(WordText: "туфлЯ", GoodOrBad: false),
//          Word(WordText: "ногтЯ", GoodOrBad: false),
//          Word(WordText: "жАлюзи", GoodOrBad: false),
//          Word(WordText: "щАвель", GoodOrBad: false),
//          Word(WordText: "кЕдровый", GoodOrBad: false),
//          Word(WordText: "дешевизнА", GoodOrBad: false),
//          Word(WordText: "Оптовый", GoodOrBad: false),
//          Word(WordText: "зАвидно", GoodOrBad: false),
//          Word(WordText: "врУчит", GoodOrBad: false),
//          Word(WordText: "завсегдатАй", GoodOrBad: false),
//          Word(WordText: "насОрит", GoodOrBad: false),
//          Word(WordText: "облИлась", GoodOrBad: false),
//          Word(WordText: "сливОвый", GoodOrBad: false),
//          Word(WordText: "иксОв", GoodOrBad: false),
//          Word(WordText: "отклЮченный", GoodOrBad: false),
//          Word(WordText: "грАжданство", GoodOrBad: false),
//          Word(WordText: "прозОрлива", GoodOrBad: false),
//          Word(WordText: "сОрит", GoodOrBad: false)]


    
    


    override func viewDidLoad() {
        super.viewDidLoad()
        
        if GoodWords.isEmpty {
            GoodWords = loadWords(fileName: "good_words", isGood: true)
        }

        if BadWords.isEmpty {
            BadWords = loadWords(fileName: "bad_words", isGood: false)
        }
        
        if kounter<=purpose{
            
            let button = UIButton(frame: CGRect(x: 30, y: 235, width: 345, height: 40))
            view.addSubview(button)
            ButMass.append(button)
            button.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button.layer.cornerRadius = 20
            button.layer.masksToBounds=true
            
            let button2=UIButton(frame: CGRect(x: 30, y: 280, width: 345, height: 40))
            view.addSubview(button2)
            ButMass.append(button2)
            button2.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button2.layer.cornerRadius = 20
            button2.layer.masksToBounds=true
            
            let button3=UIButton(frame: CGRect(x: 30, y: 325, width: 345, height: 40))
            view.addSubview(button3)
            ButMass.append(button3)
            button3.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button3.layer.cornerRadius = 20
            button3.layer.masksToBounds=true
            
            let button4=UIButton(frame: CGRect(x: 30, y: 370, width: 345, height: 40))
            view.addSubview(button4)
            ButMass.append(button4)
            button4.backgroundColor = #colorLiteral(red: 0.5647058824, green: 0.5333333333, blue: 0.831372549, alpha: 0.5)
            button4.layer.cornerRadius = 20
            button4.layer.masksToBounds=true
                
            
            
            
            let WrongId = Int.random(in: 0..<BadWords.count)
            let GoodId1 = Int.random(in: 0..<GoodWords.count)
            var GoodId2 = Int.random(in: 0..<GoodWords.count)
            while GoodId2==GoodId1 {
                GoodId2 = Int.random(in: 0..<GoodWords.count)
            }
            var GoodId3 = Int.random(in: 1..<GoodWords.count)
            while GoodId3==GoodId2 {
                GoodId3 = Int.random(in: 1..<GoodWords.count)
            }
            while GoodId3==GoodId1 {
                GoodId3 = Int.random(in: 1..<GoodWords.count)
            }
            curret = WrongId

            print(curret, BadWords[curret])
           
            myButton(Wrong: BadWords[WrongId], Good1: GoodWords[GoodId1], Good2: GoodWords[GoodId2], Good3: GoodWords[GoodId3], ButMass: ButMass)

            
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
    
    
    func loadWords(fileName: String, isGood: Bool) -> [Word] {
        guard let path = Bundle.main.path(forResource: fileName, ofType: "txt") else {
            return []
        }

        do {
            let text = try String(contentsOfFile: path, encoding: .utf8)

            var words: [Word] = []

            for line in text.components(separatedBy: .newlines) {
                let word = line.trimmingCharacters(in: .whitespacesAndNewlines)

                if !word.isEmpty {
                    words.append(
                        Word(
                            WordText: word,
                            GoodOrBad: isGood
                        )
                    )
                }
            }

            return words
        } catch {
            print(error)
            return []
        }
    }
    
    
    func myButton(Wrong:Word, Good1:Word,Good2:Word,Good3:Word, ButMass:Array<UIButton>){
        var Words = [Word]()
        Words=[Good1,Good2,Good3]
        let q = Int.random(in: 0..<4)
        Words.insert(Wrong, at: q)
        for i in 0...3{
            if i==q{
                ButMass[i].isHidden=false
                ButMass[i].isEnabled = true
                ButMass[i].setTitle(Wrong.WordText, for: .normal)
                ButMass[i].addTarget(self, action: #selector(GoodClick), for: .touchDown)
                
                            }
            else{
                ButMass[i].isHidden=false
                ButMass[i].isEnabled = true
                ButMass[i].setTitle(Words[i].WordText, for: .normal)
                ButMass[i].addTarget(self, action: #selector(BadClick), for: .touchDown)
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
            ButMass=[]
            kounter+=1
            ball+=1
            print(BadWords[curret-1])
            BadWords.remove(at: (curret-1))
            
            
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
            ButMass=[]
            kounter+=1
            
            self.viewDidLoad()
        }

    }
}
