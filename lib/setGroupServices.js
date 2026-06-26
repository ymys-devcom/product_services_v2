if (!currentGroup.value || !query_assiciated_services.data) { return }

let g = currentGroup.value;
g.AssociatedServicesList = formatDataAsArray(query_assiciated_services.data);
currentGroup.setValue(g);
