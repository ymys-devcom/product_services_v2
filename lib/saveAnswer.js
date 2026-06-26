var isNewAnswer = false;
var answer = currentAnswer.value;
if (answer == null) {
  answer = {AnswerID: null};
  isNewAnswer = true;
}

answer.Answer = textAnswer.value;
answer.ServiceID = selectAnswerService.value;
answer.ServiceName = selectAnswerService.selectedLabel;
answer.RelatedProductGroupID = selectAnswerGroup.value;
answer.RelatedQuestionID = selectAnswerDependentQuestion.value;
answer.ServicePrice = selectAnswerService.value != null && segmentAnswerPrice.value == "Free" ? 0 : null /*service.value.DiscountPrice*/ ;

if (currentQuestionAnswers.value.length > 0) {
  const list = currentQuestionAnswers.value;
  if (isNewAnswer) {
    list.push(answer);
  } else {
    const index = list.findIndex(a => (answer.AnswerID > 0 && a.AnswerID == answer.AnswerID) || 
                                      (answer.AnswerID == null && a.AnswerID == null && a.Answer == answer.Answer));
    if (index != -1) {
      list[index] = answer;
    }
  }
  currentQuestionAnswers.setValue(list);
} else {
  currentQuestionAnswers.setValue([answer]);  
}

const q = currentQuestion.value ?? {};
q.IsEdited = true;
currentQuestion.setValue(q);

modalQuestionAnswer.hide();