function flattenQueryData(data) {
  const result = {};
  for (const key in data) {
    result[key] = Array.isArray(data[key]) ? data[key][0] : data[key];
  }
  return result;
}

// Example usage:
const flat = flattenQueryData(query_service.data);
service.setValue(flat);

isLoading.setValue(false);