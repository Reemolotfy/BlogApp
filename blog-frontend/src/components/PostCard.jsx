"use client";
import { useState } from "react";
import axios from "axios";

export default function PostCard({ post, onDeleted }) {
  const [editing, setEditing] = useState(false);
  const [form, setForm] = useState({ title: post.title || "", content: post.content || "" });

  const handleChange = e => setForm({ ...form, [e.target.name]: e.target.value });

  const handleUpdate = async () => {
    try {
      await axios.patch(
        `http://localhost:3000/posts/${post.id}`,
        form,
        { headers: { Authorization: `Bearer ${localStorage.getItem("token")}` } }
      );
      setEditing(false);
      window.location.reload();
    } catch (err) {
      console.error(err);
    }
  };

  const handleDelete = async () => {
    if (!confirm("Delete this post?")) return;
    try {
      await axios.delete(`http://localhost:3000/posts/${post.id}`, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` },
      });
      if (onDeleted) onDeleted(post.id);
    } catch (err) {
      console.error(err);
    }
  };

  return (
    <div className="bg-black text-white p-4 rounded-lg shadow-lg hover:shadow-xl transition-shadow">
      <div className="flex gap-3">
        <img
          src={post.user?.image || "/default-avatar.png"}
          alt="Profile"
          className="w-12 h-12 rounded-full object-cover border border-gray-700"
        />
        <div className="flex-1">
          <div className="flex justify-between items-start">
            <div>
              <p className="font-bold">{post.user?.name || "Unknown"}</p>
              <p className="text-gray-400 text-sm">
                @{post.user?.email?.split("@")[0] || "unknown"}
              </p>
            </div>
            <div className="flex gap-2">
              <button onClick={() => setEditing(!editing)} className="text-blue-400 text-sm">Edit</button>
              <button onClick={handleDelete} className="text-red-500 text-sm">Delete</button>
            </div>
          </div>

          {editing ? (
            <div className="flex flex-col gap-2 mt-2">
              <input
                name="title"
                value={form.title}
                onChange={handleChange}
                className="border p-2 rounded bg-gray-800 text-white border-gray-600"
                placeholder="Title"
              />
              <textarea
                name="content"
                value={form.content}
                onChange={handleChange}
                className="border p-2 rounded bg-gray-800 text-white border-gray-600"
                placeholder="What's on your mind?"
              />
              <button onClick={handleUpdate} className="bg-blue-500 text-white p-2 rounded">Save</button>
            </div>
          ) : (
            <p className="mt-2">{post.content || ""}</p>
          )}

          <div className="flex gap-2 mt-2 flex-wrap">
            {post.tags?.map(tag => (
              <span key={tag.id} className="text-blue-400 text-xs bg-gray-800 px-2 py-1 rounded">
                #{tag.name}
              </span>
            ))}
          </div>

          <div className="mt-3 border-t border-gray-700 pt-2">
            {post.comments?.map(c => (
              <div key={c.id} className="flex justify-between items-center mb-2">
                <div>
                  <span className="text-gray-300">{c.content}</span>{" "}
                  <small className="text-gray-500">by {c.user?.name || "Unknown"}</small>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
