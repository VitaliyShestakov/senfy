"""Author a modular Spine cat: independent artwork, joint chains and clips.

Only atlas and skeleton metadata are written. PNG pixels remain unchanged.
"""
import json
import math
import struct
from pathlib import Path

ASSETS = Path(__file__).resolve().parent.parent / 'assets' / 'companion'
PARTS = ['body', 'head', 'head_closed', 'tail', 'upper_leg', 'paw']
UPPER = 22.0
LOWER = 22.0
HIPS = [('hind-far', -34, -7, -1, .5), ('fore-far', 34, -7, 1, 0),
        ('hind-near', -34, -7, -1, 0), ('fore-near', 34, -7, 1, .5)]


def png_size(filename):
    with (ASSETS / filename).open('rb') as source:
        return struct.unpack('>II', source.read(24)[16:24])


def inverse_leg(x, y, bend):
    cosine = max(-.995, min(.995, (x*x + y*y - UPPER*UPPER - LOWER*LOWER) / (2*UPPER*LOWER)))
    lower = bend * math.acos(cosine)
    upper = math.atan2(y, x) - math.atan2(LOWER*math.sin(lower), UPPER + LOWER*math.cos(lower))
    return math.degrees(upper), math.degrees(lower)


def transform_to_body(x, y, body_y, body_rotation, scale_y):
    angle = math.radians(-body_rotation)
    y -= body_y
    return x*math.cos(angle) - y*math.sin(angle), (x*math.sin(angle) + y*math.cos(angle)) / scale_y


def pose_tracks(frames):
    tracks = {name: {'rotate': [], 'translate': [], 'scale': []} for name in ['body', 'head', 'tail', 'tail-tip']}
    for name, _, _, _, _ in HIPS:
        tracks[name] = {'rotate': []}
        tracks[name + '-shin'] = {'rotate': []}
        tracks[name + '-foot'] = {'rotate': []}
        tracks[name]['translate'] = []
    for time, body_y, body_angle, scale_y, head_angle, head_y, tail_angle, tip_angle, feet in frames:
        tracks['body']['translate'].append({'time': time, 'y': body_y - 48})
        tracks['body']['rotate'].append({'time': time, 'value': body_angle})
        tracks['body']['scale'].append({'time': time, 'x': 1, 'y': scale_y})
        tracks['head']['translate'].append({'time': time, 'y': head_y})
        tracks['head']['rotate'].append({'time': time, 'value': head_angle})
        tracks['tail']['rotate'].append({'time': time, 'value': tail_angle})
        tracks['tail-tip']['rotate'].append({'time': time, 'value': tip_angle})
        for name, hip_x, hip_y, bend, _ in HIPS:
            x, y = transform_to_body(*feet[name], body_y, body_angle, scale_y)
            lift = 12 * max(0, min(1, -head_y / 24))
            tracks[name]['translate'].append({'time': time, 'y': lift})
            upper, lower = inverse_leg(x - hip_x, y - hip_y - lift, bend)
            tracks[name]['rotate'].append({'time': time, 'value': upper + 90})
            tracks[name + '-shin']['rotate'].append({'time': time, 'value': lower})
            tracks[name + '-foot']['rotate'].append({'time': time, 'value': -body_angle-upper-lower-90})
    return {bone: {key: value for key, value in timelines.items() if value} for bone, timelines in tracks.items()}


def resting_feet():
    return {name: (x + (2 if x > 0 else -2), 16) for name, x, _, _, _ in HIPS}


def gait(period, climbing=False):
    frames = []
    for step in range(33):
        t = step / 32
        phase = t * 2 * math.pi
        body_y = 47 + math.cos(phase * 2) * .8
        feet = {}
        for name, x, _, _, offset in HIPS:
            stride = (t + offset) % 1
            # A planted backward stroke, followed by a lifted forward swing.
            if stride < .6:
                dx = 17 - stride / .6 * 34
                lift = 0
            else:
                swing = (stride - .6) / .4
                dx = -17 + swing * 34
                lift = math.sin(swing * math.pi) * (12 if climbing else 8)
            feet[name] = (x + dx, 16 + lift)
        frames.append((round(t*period, 5), body_y, math.sin(phase) * 1.1, 1,
                       math.sin(phase + .4)*2, 0,
                       math.sin(phase - .6)*10, math.sin(phase - 1.3)*13, feet))
    return {'bones': pose_tracks(frames), 'slots': {'face': {'attachment': [{'name': 'head'}]}}}


def folded_frame(t, amount):
    smooth = amount * amount * (3 - 2*amount)
    feet = {name: (x + (10 if x > 0 else 4)*smooth, 16) for name, x, _, _, _ in HIPS}
    return (t, 48 - 26*smooth, -3*smooth, 1 - .18*smooth,
            -7*smooth, -24*smooth, -72*smooth, -38*smooth, feet)


def transition(reverse=False):
    duration = .9
    frames = [folded_frame(round(step*duration/18, 5), 1-step/18 if reverse else step/18) for step in range(19)]
    return {'bones': pose_tracks(frames), 'slots': {'face': {'attachment': [
        {'name': 'head_closed' if reverse else 'head'},
        {'time': .25 if reverse else .65, 'name': 'head' if reverse else 'head_closed'},
    ]}}}


def write_rig():
    atlas = []
    for part in PARTS:
        filename = f'cat_rig_{part}.png'
        width, height = png_size(filename)
        if part == 'paw':
            # Atlas subregions give the ankle its own image attachment; the
            # source raster remains untouched.
            regions = []
            for region, (x, y, w, h) in [('shin', (.24, .10, .50, .65)), ('paw', (.25, .66, .53, .24))]:
                rect = ', '.join(str(round(value)) for value in (x*width, y*height, w*width, h*height))
                regions.append(f'{region}\nbounds: {rect}\n')
            atlas.append(f'{filename}\nsize: {width}, {height}\nfilter: Linear, Linear\n'+''.join(regions))
        else:
            atlas.append(f'{filename}\nsize: {width}, {height}\nfilter: Linear, Linear\n{part}\nbounds: 0, 0, {width}, {height}\n')
    (ASSETS / 'cat_shell.atlas').write_text('\n'.join(atlas))

    bones = [{'name': 'root'}, {'name': 'body', 'parent': 'root', 'y': 48},
             {'name': 'head', 'parent': 'body', 'x': 40, 'y': 22},
             {'name': 'tail', 'parent': 'body', 'x': -45, 'y': 8},
             {'name': 'tail-tip', 'parent': 'tail', 'y': 28}]
    slots = [{'name': 'tail', 'bone': 'tail', 'attachment': 'tail'}]
    attachments = {}
    indices = {bone['name']: index for index, bone in enumerate(bones)}
    tail_uvs, tail_vertices, tail_triangles = [], [], []
    # Only the isolated tail is skinned to its two bones.
    for row in range(9):
        v = row / 8
        y = -6 + (1-v)*60
        weight = max(0, min(1, (y-10)/30))
        for col in range(5):
            u = col / 4
            x = (u-.5)*36
            tail_uvs.extend([u, v])
            tail_vertices.extend([2, indices['tail'], x, y, 1-weight,
                                  indices['tail-tip'], x, y-28, weight])
    for row in range(8):
        for col in range(4):
            a = row*5+col
            tail_triangles.extend([a, a+5, a+1, a+1, a+5, a+6])
    attachments['tail'] = {'tail': {'type': 'mesh', 'uvs': tail_uvs, 'vertices': tail_vertices,
                                  'triangles': tail_triangles, 'width': 36, 'height': 60}}
    for name, x, y, _, _ in HIPS:
        bones.extend([{'name': name, 'parent': 'body', 'x': x, 'y': y, 'rotation': -90, 'length': UPPER},
                      {'name': name+'-shin', 'parent': name, 'x': UPPER, 'length': LOWER},
                      {'name': name+'-foot', 'parent': name+'-shin', 'x': LOWER, 'rotation': 90}])
    # Far limbs sit behind the torso; near limbs sit in front of it.
    for layer in ('far', 'body', 'near'):
        if layer == 'body':
            slots.append({'name': 'body', 'bone': 'body', 'attachment': 'body'})
            attachments['body'] = {'body': {'width': 128, 'height': 64}}
            continue
        for name, _, _, _, _ in HIPS:
            if not name.endswith(layer):
                continue
            for slot, bone, part, width, height, px, py, rotation in [
                    (name, name, 'upper_leg', 22, 31, 11, 0, 90),
                    (name+'-shin', name+'-shin', 'shin', 18, 27, 11, 0, 90),
                    (name+'-paw', name+'-foot', 'paw', 24, 16, 4, -4, 0)]:
                slots.append({'name': slot, 'bone': bone, 'attachment': part,
                              'color': 'dbd0c2ff' if layer == 'far' else 'ffffffff'})
                attachments[slot] = {part: {'path': part, 'x': px, 'y': py, 'rotation': rotation,
                                          'width': width, 'height': height}}
    slots.append({'name': 'face', 'bone': 'head', 'attachment': 'head'})
    attachments['face'] = {name: {'path': name, 'width': 72, 'height': 72, 'y': 12} for name in ['head', 'head_closed']}
    idle_frames, sleep_frames, pet_frames = [], [], []
    for step in range(25):
        t = step / 24
        wave = math.sin(t*2*math.pi)
        idle_frames.append((round(t*3.2, 5), 48+.7*wave, 0, 1+.012*wave, 1.5*wave, 0,
                            8*wave, 11*math.sin(t*2*math.pi-.6), resting_feet()))
        sleeping = list(folded_frame(round(t*3.6, 5), 1))
        sleeping[3] += .012*wave
        sleeping[6] += wave
        sleep_frames.append(tuple(sleeping))
        jump = math.sin(math.pi*t)**2 * 8
        pet_frames.append((round(t*1.1, 5), 48+jump, 0, 1, math.sin(t*math.pi)*8, 0,
                           math.sin(t*math.pi)*22, math.sin(t*math.pi*2)*15,
                           {name: (x, y+jump) for name, (x,y) in resting_feet().items()}))
    rig = {
        'skeleton': {'spine': '4.3', 'x': -90, 'y': 0, 'width': 180, 'height': 122},
        'bones': bones, 'slots': slots,
        'skins': [{'name': 'default', 'attachments': attachments}],
        'animations': {
            'walk': gait(.68), 'climb': gait(.76, True),
            'idle': {'bones': pose_tracks(idle_frames), 'slots': {'face': {'attachment': [{'name': 'head'}]}}},
            'lie_down': transition(), 'wake': transition(True),
            'sleep': {'bones': pose_tracks(sleep_frames), 'slots': {'face': {'attachment': [{'name': 'head_closed'}]}}},
            'pet': {'bones': pose_tracks(pet_frames), 'slots': {'face': {'attachment': [
                {'name': 'head'}, {'time': .22, 'name': 'head_closed'}, {'time': .75, 'name': 'head'}]}}},
            'blink': {'slots': {'face': {'attachment': [
                {'name': 'head'}, {'time': 2.3, 'name': 'head_closed'}, {'time': 2.43, 'name': 'head'},
                {'time': 5.4, 'name': 'head_closed'}, {'time': 5.56, 'name': 'head'}, {'time': 7, 'name': 'head'}]}}},
        },
    }
    (ASSETS / 'cat_shell.json').write_text(json.dumps(rig, separators=(',', ':'))+'\n')


if __name__ == '__main__':
    write_rig()
