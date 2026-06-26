if (editGroup.value != null) {
  const g = editGroup.value;
  g.Features = formatDataAsArray(query_group_features.data);
  editGroup.setValue(g);
}