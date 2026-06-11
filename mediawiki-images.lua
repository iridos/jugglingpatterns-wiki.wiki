function Image(el)
  -- falls Pandoc schon ein Image erkannt hat
  if el.src:match("^[fF]ile:") then
    local name = el.src:gsub("^[fF]ile:", "")
    name = name:gsub("^(%a)", string.upper)
    el.src = "https://raw.githubusercontent.com/iridos/jugglingpatterns-wiki/main/images/" .. name
    return el
  end
  if el.src:match("^[iI]mage:") then
    local name = el.src:gsub("^[iI]mage:", "")
    name = name:gsub("^(%a)", string.upper)
    el.src = "https://raw.githubusercontent.com/iridos/jugglingpatterns-wiki/main/images/" .. name
    return el
  end
  return el
end

function Link(el)
  -- MediaWiki File Links abfangen
  if el.target:match("^[fF]ile:") or el.target:match("^[iI]mage:")  then
    local name = el.target:gsub("^[fF]ile:", "")
    name = name:gsub("^[iI]mage:", "")
    name = name:gsub("^(%a)", string.upper)
    local url = "https://raw.githubusercontent.com/iridos/jugglingpatterns-wiki/main/images/" .. name

    if #el.content > 0 then
      el.content[1].text = name
    end

    return pandoc.Image(el.content, url)
  end
  return el
end
