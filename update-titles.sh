#!/bin/bash

# Update bird titles
sed -i '' '/path: birds\/bird-1.jpeg/,/title:/ s/title: .*/title: Great Egret/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-2.jpeg/,/title:/ s/title: .*/title: Blue-faced Honeyeater/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-3.jpeg/,/title:/ s/title: .*/title: Silvereye/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-4.jpeg/,/title:/ s/title: .*/title: Little Pied Cormorant/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-5.jpeg/,/title:/ s/title: .*/title: Brahminy Kite/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-6.jpeg/,/title:/ s/title: .*/title: Royal Spoonbill/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-7.jpeg/,/title:/ s/title: .*/title: Striated Pardalote/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-8.jpeg/,/title:/ s/title: .*/title: Brahminy Kite/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-9.jpeg/,/title:/ s/title: .*/title: Sacred Kingfisher/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-10.jpeg/,/title:/ s/title: .*/title: Eastern Yellow Robin/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-11.jpeg/,/title:/ s/title: .*/title: Variegated Fairy-wren/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-12.jpeg/,/title:/ s/title: .*/title: Superb Fairy-wren/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-13.jpeg/,/title:/ s/title: .*/title: Red-backed Fairy-wren/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-14.jpeg/,/title:/ s/title: .*/title: Pale-headed Rosella/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-15.jpeg/,/title:/ s/title: .*/title: Willie Wagtail/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-16.jpeg/,/title:/ s/title: .*/title: Olive-backed Oriole/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-17.jpeg/,/title:/ s/title: .*/title: Lewin'\''s Honeyeater/' src/gallery/gallery.yaml
sed -i '' '/path: birds\/bird-18.jpeg/,/title:/ s/title: .*/title: Superb Fairy-wren/' src/gallery/gallery.yaml

# Update flora titles
sed -i '' '/path: flora\/flora-1.jpeg/,/title:/ s/title: .*/title: Spear Thistle/' src/gallery/gallery.yaml
sed -i '' '/path: flora\/flora-2.jpeg/,/title:/ s/title: .*/title: Flax Lily/' src/gallery/gallery.yaml
sed -i '' '/path: flora\/flora-3.jpeg/,/title:/ s/title: .*/title: Field Cottonrose/' src/gallery/gallery.yaml

# Update wildlife titles
sed -i '' '/path: wildlife\/wildlife-1.jpeg/,/title:/ s/title: .*/title: Golden Orb Weaver/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-2.jpeg/,/title:/ s/title: .*/title: Fishes/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-3.jpeg/,/title:/ s/title: .*/title: Koala/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-4.jpeg/,/title:/ s/title: .*/title: Eastern Grey Kangaroo/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-5.jpeg/,/title:/ s/title: .*/title: Common Glider/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-6.jpeg/,/title:/ s/title: .*/title: Eastern Bearded Dragon/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-7.jpeg/,/title:/ s/title: .*/title: Lace Monitor/' src/gallery/gallery.yaml
sed -i '' '/path: wildlife\/wildlife-8.jpeg/,/title:/ s/title: .*/title: Swamp Tiger/' src/gallery/gallery.yaml

# Update sky titles (moon images)
for i in 1 2 3 4 5 19 20 21 22 23; do
  sed -i '' "/path: sky\/sky-$i.jpeg/,/title:/ s/title: .*/title: Moon/" src/gallery/gallery.yaml
done

echo "Titles updated successfully!"
