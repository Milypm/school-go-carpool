module UsersHelper
  def display_formatted_user_roles(roles)
    role_style = "inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium "

    case roles
    when ['admin']
      role_style += 'bg-blue-100 text-blue-800'
    when ['driver'] || ['driver', 'rider']
      role_style += 'bg-green-100 text-green-800'
    when ['rider']
      role_style += 'bg-purple-100 text-purple-800'
    end

    roles_string = roles.size == 1 ? roles.first.titleize : roles.map(&:titleize).join(' & ')

    content_tag(:span, "#{roles_string}", class: role_style)
  end
end