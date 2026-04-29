# Convert all notebooks in the 'articles' folder to HTML
for notebook in articles/*.ipynb; do
    if [ -f "$notebook" ]; then
        # Define the target directory for the HTML files
        target_dir="articles"  # Ensure the target directory exists

        # Create the target directory if it doesn't exist
        mkdir -p "$target_dir"

        # Convert the notebook to HTML and save it in the target directory
        echo "Converting $notebook to HTML..."
        jupyter nbconvert --to html "$notebook" --output "$(basename ${notebook%.ipynb}.html)"
    else
        echo "Skipping $notebook (not a valid file)"
    fi
done