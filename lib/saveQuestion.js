var question = currentQuestion.value;

if (question == null) {
  question = {
    Id: null,
    MinRangeValue: null,
    MinRangeFeatureId: null,
    MaxRangeValue: null,
    MaxRangeFeatureId: null,
    IncrementValue: null,
    IncrementFeatureId: null
  }
}
question.Description = richTextQuestionHelpText.value;
question.IsRequired = isRequiredQuestion.value;
question.Question = textQuestionTtile.value;
question.SortOrder = textQuestionSortOrder.value;

var range = null;
if (selectQuestionType.value == "range") {
  range = [{
    MinRangeValue: textMinValue.value.trim() == "" ? null : textMinValue.value,
    MinRangeFeatureId: selectMinValue.value,
    MaxRangeValue: textMaxValue.value.trim() == "" ? null : textMaxValue.value,
    MaxRangeFeatureId: selectMaxValue.value,
    IncrementValue: textIncrement.value.trim() == "" ? null : textIncrement.value,
    IncrementFeatureId: selectIncrement.value
  }];
  question.UOM = textQuestionUOM.value;
} /*else if (question.MinRangeValue != null || 
          question.MinRangeFeatureId != null || 
          question.MaxRangeValue != null || 
          question.MaxRangeFeatureId != null || 
          question.IncrementValue != null || 
          question.IncrementFeatureId != null) {
  range = [{
    minRangeValue: question.MinRangeValue,
    minRangeFeatureId: question.MinRangeFeatureId,
    maxRangeValue: question.MaxRangeValue,
    maxRangeFeatureId: question.MaxRangeFeatureId,
    incrementValue: question.IncrementValue,
    incrementFeatureId: question.IncrementFeatureId
  }];
}*/

question.AnswersRange = range;
question.Answers = currentQuestionAnswers.value;
await currentQuestion.setValue(question);

query_question_add_update.trigger({
  onSuccess: function (data) {
    currentQuestion.setValue(null);
    query_question_answers.trigger();
    query_questions.trigger();
    modalQuestion.hide();
  }
});