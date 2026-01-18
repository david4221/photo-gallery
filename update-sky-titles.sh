#!/bin/bash

# Update sky titles with proper designations
sed -i '' '/path: sky\/sky-6.jpeg/,/title:/ s/title: .*/title: NGC 5566/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-7.jpeg/,/title:/ s/title: .*/title: M104 - Sombrero Galaxy/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-8.jpeg/,/title:/ s/title: .*/title: Gum 49/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-9.jpeg/,/title:/ s/title: .*/title: M83 - Southern Pinwheel Galaxy/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-10.jpeg/,/title:/ s/title: .*/title: NGC 5128 - Centaurus A/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-11.jpeg/,/title:/ s/title: .*/title: NGC 6188/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-12.jpeg/,/title:/ s/title: .*/title: M8 - Lagoon Nebula/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-13.jpeg/,/title:/ s/title: .*/title: M20 - Trifid Nebula/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-14.jpeg/,/title:/ s/title: .*/title: NGC 6334 - Cat'\''s Paw Nebula/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-15.jpeg/,/title:/ s/title: .*/title: M24 - Sagittarius Star Cloud/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-16.jpeg/,/title:/ s/title: .*/title: Barnard 84/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-17.jpeg/,/title:/ s/title: .*/title: NGC 7293 - Helix Nebula/' src/gallery/gallery.yaml
sed -i '' '/path: sky\/sky-18.jpeg/,/title:/ s/title: .*/title: M13 - Hercules Globular Cluster/' src/gallery/gallery.yaml

echo "Deep space object titles updated successfully!"
