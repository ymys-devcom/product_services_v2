if (editGroup.value != null) {
  const g = editGroup.value;
  g.Items = formatDataAsArray(query_group_items.data);
  editGroup.setValue(g);
}