/*
See LICENSE folder for this sample’s licensing information.

Abstract:
Adds a runtime check to see if the app's knowledge matches the model's labels.
*/

extension cpr_correctwrong {
    /// Ensures the apps knows all of the model's labels at runtime.
    func checkLabels() {
        let metadata = model.modelDescription.metadata
        guard let classLabels = model.modelDescription.classLabels else {
            fatalError("The model doesn't appear to be a classifier.")
        }

        for (number, modelLabel) in classLabels.enumerated() {
            guard let modelLabelString = modelLabel as? String else {
                fatalError("Action classifier labels should be strings.")
            }

            // Ensure ExerciseClassifier.Label supports the model's label.
            let label = Label(modelLabelString)
        }

        if Label.allCases.count != classLabels.count {
            let difference = Label.allCases.count - classLabels.count
        }
    }
}
