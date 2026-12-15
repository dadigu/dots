-- Paddings shared by every style. Bar and pill geometry lives in the style
-- (theme/styles/). Only one-off nudges inside popups stay local to items.
return {
  edge = 6, -- bar padding at the screen edges
  item = 5, -- default padding around every item
  text = 3, -- default padding around icons and labels
  section = 7, -- gap between the apple and the workspaces
  inset = 8, -- horizontal padding inside single-item pills
  tight = 1, -- outer padding of items that own their pill
  workspace = 10, -- inner padding of workspace pills

  popup = {
    width = 250,
    wide = 350, -- notification lists
    blur = 50,
    border = 2,
  },
}
