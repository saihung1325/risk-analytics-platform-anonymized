{% macro risk_band(score_expression) %}
case
  when {{ score_expression }} >= 80 then 'HIGH'
  when {{ score_expression }} >= 50 then 'MEDIUM'
  else 'LOW'
end
{% endmacro %}
