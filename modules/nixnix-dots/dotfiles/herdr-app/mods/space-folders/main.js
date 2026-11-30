// Folder dialogs for the Spaces sidebar: make one (optionally with a space
// already in it), rename one, or delete one. Opened as a dialog with props
// { mode: "new", space? }, { mode: "rename", id, value } or
// { mode: "delete", id, name, count }. Writes shared "space.folders".

import { View, div } from "gpui-kit";
import { v_flex, h_flex, InputState, Input } from "gpui-base";
import { props, closeOverlay, shared, setShared, theme } from "herdr";

// User folders: { v: 1, folders: [{ id, name }], spaces: { spaceId: folderId } }.
function folderState() {
  const raw = shared("space.folders");
  const src = raw && typeof raw === "object" ? raw : {};
  const folders = Array.isArray(src.folders)
    ? src.folders.filter((f) => f && typeof f.id === "string" && typeof f.name === "string").map((f) => ({ id: f.id, name: f.name }))
    : [];
  const spaces = {};
  if (src.spaces && typeof src.spaces === "object" && !Array.isArray(src.spaces))
    for (const [id, folder] of Object.entries(src.spaces)) if (typeof folder === "string") spaces[id] = folder;
  return { v: 1, folders, spaces };
}

const saveFolders = (st) => setShared("space.folders", { v: 1, folders: st.folders, spaces: st.spaces });

function newId(folders) {
  let id;
  do id = `f${Date.now().toString(36)}${Math.random().toString(36).slice(2, 8)}`;
  while (folders.some((f) => f.id === id));
  return id;
}

export default class SpaceFolders extends View {
  init(_props, cx) {
    const p = props() ?? {};
    this.mode = p.mode ?? "new";
    this.error = null;
    this.text = typeof p.value === "string" ? p.value : "";
    this.handle = cx.focus_handle();
    if (this.mode === "delete") {
      this.handle.focus();
    } else {
      this.input = InputState.new({ value: this.text, placeholder: "Folder name" });
      if (this.text) this.input.set_selected_range({ start: 0, end: this.text.length });
      this.input.on("change", (_e, cx) => { this.text = this.input.value(); this.error = null; cx.notify(); });
      this.input.on("submit", (_e, cx) => this.submit(cx));
      this.inputFocused = true;
      this.input.on("focus", (_e, cx) => { this.inputFocused = true; cx.notify(); });
      this.input.on("blur", (_e, cx) => { this.inputFocused = false; cx.notify(); });
      this.input.focus();
      cx.timer.after(600, () => this.input.focus());
    }
  }

  close() {
    closeOverlay(props().overlay);
  }

  submit(cx) {
    if (this.mode === "delete") this.remove(cx);
    else this.save(cx);
  }

  save(cx) {
    const p = props() ?? {};
    const name = this.text.trim();
    if (!name) {
      this.error = "Give the folder a name.";
      cx.notify();
      return;
    }
    const st = folderState();
    const other = st.folders.find((f) => f.id !== p.id && f.name.toLowerCase() === name.toLowerCase());
    if (other) {
      this.error = `There is already a folder named \u201c${other.name}\u201d.`;
      cx.notify();
      return;
    }
    if (this.mode === "rename") {
      const folder = st.folders.find((f) => f.id === p.id);
      if (!folder) {
        this.error = "That folder is gone.";
        cx.notify();
        return;
      }
      folder.name = name;
    } else {
      const id = newId(st.folders);
      st.folders.push({ id, name });
      if (typeof p.space === "string" && p.space) st.spaces[p.space] = id;
    }
    saveFolders(st);
    this.close();
  }

  remove(cx) {
    const p = props() ?? {};
    const st = folderState();
    st.folders = st.folders.filter((f) => f.id !== p.id);
    for (const [space, folder] of Object.entries(st.spaces)) if (folder === p.id) delete st.spaces[space];
    saveFolders(st);
    this.close();
  }

  key(e, cx) {
    if (e.key === "escape") this.close();
    else if (e.key === "enter" && this.mode === "delete") this.submit(cx);
    else return;
    cx.stop_propagation();
  }

  title() {
    return this.mode === "rename" ? "Rename folder" : this.mode === "delete" ? "Delete folder" : "New folder";
  }

  button(id, text, primary, action, t) {
    const bg = primary ? (this.mode === "delete" ? t.blocked : t.solid) : t.raised;
    const fg = primary ? t.solid_foreground : t.foreground;
    return h_flex().id(id).h(32).px(14).items_center().rounded(8).border_1()
      .border_color(primary ? bg : t.input).bg(bg).text_color(fg).text_size(12.5).font_medium()
      .cursor_pointer().hover((s) => s.opacity(0.88)).on_click(action).child(text);
  }

  render() {
    const t = theme();
    const p = props() ?? {};
    const st = folderState();
    const folder = st.folders.find((f) => f.id === p.id);
    const name = folder?.name ?? (typeof p.name === "string" ? p.name : "");
    const count = Object.values(st.spaces).filter((id) => id === p.id).length;
    const hint = this.error
      ? this.error
      : this.mode === "new" && typeof p.space === "string" && p.space
        ? "The space will move into it."
        : null;
    const detail = count === 0
      ? "No spaces are in it."
      : count === 1
        ? "1 space in it will move back to the unfiled list."
        : `${count} spaces in it will move back to the unfiled list.`;
    return v_flex()
      .id("space-folders")
      .track_focus(this.handle)
      .on_key_down((e, cx) => this.key(e, cx))
      .size_full()
      .min_h(0)
      .p(18)
      .bg(t.popover)
      .text_color(t.foreground)
      .child(h_flex().items_center()
        .child(div().flex_1().text_size(15).font_semibold().child(this.title()))
        .child(div().text_size(11).text_color(t.dim).child("Esc")))
      .when(this.mode === "delete", (el) => el
        .child(div().pt(16).text_size(13).child(`Delete \u201c${name}\u201d?`))
        .child(div().pt(8).text_size(12.5).line_height("18px").text_color(t.muted).child(detail)))
      .when(this.mode !== "delete", (el) => el
        .child(div().pt(14).pb(6).text_size(11.5).text_color(t.dim).child("Name"))
        .child(Input.new(this.input).h(36).px(10).rounded(9).border_1()
          .border_color(this.inputFocused ? t.accent : t.input)
          .bg(t.background).text_size(12.8).text_color(t.foreground))
        .when(Boolean(hint), (el) => el.child(div().pt(6).text_size(11.5).text_color(this.error ? t.blocked : t.dim).child(hint))))
      .child(h_flex().pt(18).gap(8).justify_end()
        .child(this.button("sf-cancel", "Cancel", false, () => this.close(), t))
        .child(this.button("sf-save", this.mode === "delete" ? "Delete" : this.mode === "rename" ? "Rename" : "Create", true, (_e, cx) => this.submit(cx), t)));
  }
}
