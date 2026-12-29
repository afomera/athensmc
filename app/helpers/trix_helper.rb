module TrixHelper
  # Renders a Trix editor backed by a hidden field for the given form builder.
  def trix_editor(form, attribute, **options)
    input_id = "trix_input_#{form.field_id(attribute)}"

    safe_join([
      form.hidden_field(attribute, id: input_id),
      tag.trix_editor(input: input_id, class: "trix-content", **options)
    ])
  end
end
