async function loadMarkdown(path_to_md_file) {
    try {
        const response = await fetch(path_to_md_file);
        if (!response.ok) throw new Error(`Failed to load ${path_to_md_file}`);
        const text = await response.text();
        document.getElementById('content').innerHTML = marked.parse(text);

        if (window.MathJax) {
            MathJax.typeset();
        }
    } catch (error) {
        document.getElementById('content').innerHTML = `<p style="color:red;">Error: ${error.message}</p>`;
    }
}

window.loadMarkdown = loadMarkdown;