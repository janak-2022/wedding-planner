//
//  CountdownWidgetBundle.swift
//  CountdownWidget
//
//  Created by OpenXcell on 27/08/25.
//

import WidgetKit
import SwiftUI

@main
struct CountdownWidgetBundle: WidgetBundle {
    var body: some Widget {
        CountdownWidget()
        CountdownWidgetControl()
        CountdownWidgetLiveActivity()
    }
}
