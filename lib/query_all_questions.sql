call frGetProductServiceQuestions({{ServiceID}});
/*
Select s.*, count (sqr.Id) as RangeCount, count (sqa.Id) as ListCount,
  sqr.MinRangeValue, sqr.MinRangeFeatureId, sqr.MaxRangeValue, sqr.MaxRangeFeatureId, sqr.IncrementValue, sqr.IncrementFeatureId 
from ServiceQuestion s 
  left join ServiceQuestionAnswerRange sqr on sqr.ServiceQuestionId = s.Id
  left join ServiceQuestionAnswer sqa on sqa.ServiceQuestionId = s.Id 
Where s.ServiceId = { {ServiceID}} 
group by s.Id
order by s.SortOrder
*/