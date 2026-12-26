"""Export both sprite sheets from editable assets.js. Requires Python Pillow + Node."""
from pathlib import Path
import json, subprocess
from PIL import Image

out = Path(__file__).resolve().parent
code = "require(process.argv[1]);console.log(JSON.stringify(PixelKit))"
x = json.loads(subprocess.check_output(['node','-e',code,str(out/'assets.js')], text=True))
sheets = []
for name in ('bright','dim'):
    image = Image.new('RGBA',(56,16),(0,0,0,0))
    manifest = {}
    for i,(k,rows) in enumerate(x['art'].items()):
        col,row = i%7,i//7
        assert len(rows)==8 and all(len(line)==8 for line in rows)
        for y,line in enumerate(rows):
            for xx,c in enumerate(line):
                if c in x[name]:
                    image.putpixel((col*8+xx,row*8+y),tuple(bytes.fromhex(x[name][c][1:]))+(255,))
        manifest[k]={'x':col*16,'y':row*16,'w':16,'h':16}
    image = image.resize((112,32),Image.Resampling.NEAREST)
    image.save(out/f'atlas-{name}.png')
    sheets.append(image)
assert sheets[0].getchannel('A').tobytes()==sheets[1].getchannel('A').tobytes()
(out/'atlas.json').write_text(json.dumps(manifest,indent=2)+'\n')
preview=Image.new('RGB',(672,396),'#181e2b')
for i,sheet in enumerate(sheets):
    sz=sheet.resize((672,192),Image.Resampling.NEAREST)
    preview.paste(sz,(0,204*i),sz)
preview.save(out/'atlas-preview.png')
