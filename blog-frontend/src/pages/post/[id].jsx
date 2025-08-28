const handleCommentDelete = async (commentId) => {
  if (!confirm("Delete this comment?")) return;
  try {
    await axios.delete(
      `http://localhost:3000/comments/${commentId}`,
      { headers: { Authorization: `Bearer ${localStorage.getItem("token")}` } }
    );
    setComments(comments.filter(c => c.id !== commentId));
  } catch (err) {
    console.error(err);
  }
};

const handleCommentUpdate = async (commentId, newContent) => {
  try {
    await axios.patch(
      `http://localhost:3000/comments/${commentId}`,
      { content: newContent },
      { headers: { Authorization: `Bearer ${localStorage.getItem("token")}` } }
    );
    setComments(comments.map(c => c.id === commentId ? { ...c, content: newContent } : c));
  } catch (err) {
    console.error(err);
  }
};
