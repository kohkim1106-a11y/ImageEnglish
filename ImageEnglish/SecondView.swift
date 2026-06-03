//
//  SecondView.swift
//  ImageEnglish
//
//  Created by 松江航希 on 2023/06/28.
//

import Foundation
struct SecondView: View {
    let imageName: String
    let text: String
    
    var body: some View {
        VStack  {
            Image(imageName)
                .resizable()
                .frame(width: 400, height: 400)
            
            Text(text).font(.system(size: 70, weight: .black, design: .default))
            
            VStack(spacing : 48.0){
                Text("物流").font(.system(size: 50, weight: .black, design: .default))
                
                HStack (spacing : 70) {
                    Button (action: {
                        print("tap button")
                    }, label: {
                        Image("cross")
                            .foregroundColor(Color.blue)
                    })
                    
                    Button(action: {
                        print("tap button")
                    },label:  {
                        Image("circle")
                            .foregroundColor(Color.red)
                    })
                }
            }
        }
        .padding()
    }
}
