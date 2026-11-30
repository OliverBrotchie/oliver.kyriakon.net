-- The source marks its page break with two rules, sometimes with a <br> between
-- them. Emit a real break, and drop any rule left dangling at the end.
local function is_rule(block)
  return block.t == 'RawBlock'
    and tostring(block.format):match('html')
    and block.text:match('<hr')
end

local function is_blank(block)
  if block.t ~= 'Plain' and block.t ~= 'Para' then return false end
  for _, inl in ipairs(block.content) do
    local br = inl.t == 'RawInline'
      and tostring(inl.format):match('html')
      and inl.text:match('<br')
    if inl.t ~= 'LineBreak' and not br then return false end
  end
  return true
end

function Blocks(blocks)
  if #blocks > 0 and is_rule(blocks[#blocks]) then
    blocks:remove(#blocks)
  end
  local out = pandoc.Blocks({})
  local i = 1
  while i <= #blocks do
    if is_rule(blocks[i]) then
      local j = i + 1
      while j <= #blocks and is_blank(blocks[j]) do j = j + 1 end
      if j <= #blocks and is_rule(blocks[j]) then
        out:insert(pandoc.RawBlock('html', '<div class="page-break"></div>'))
        i = j + 1
      else
        out:insert(blocks[i])
        i = i + 1
      end
    else
      out:insert(blocks[i])
      i = i + 1
    end
  end
  return out
end
