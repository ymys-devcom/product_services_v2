call frGetProductServiceQuestionAnswers({{QuestionID}});

/*Select 
  sqa.*, s.Name as ServiceName 
from ServiceQuestionAnswer sqa 
  LEFT JOIN Services s ON (s.ServiceID = sqa.ServiceId)
Where ServiceQuestionId = { { serviceQuestionID }}*/