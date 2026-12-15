gg=$<.read.split(/\n\n/)

recursive_rooms = {}
fixed_rooms = {}

n = 0

(0...gg.size/3).map{
    |ri|
    name, rec, mundane = gg[ri*3].chomp, gg[ri*3+1], gg[ri*3+2]
    room_name = name[-3]
    
    recursive_rooms[room_name] = rec.split.map(&:chomp)
    fixed_rooms[room_name] = mundane.split.map(&:chomp)

    n=recursive_rooms[room_name].size
}

rooms = recursive_rooms.keys


def dijkstra(g, st)
  dist, q = {}, [[0, st]]
  while q[0]
    c, u = q.shift
    dist[u]||=(g[u].each{|v,w|dist[v]||q.insert(q.bsearch_index{|d,_|d>c+w}||-1,[c+w, v])};c)
  end
  dist
end

prev_distances = {}
dirs = [[-1, 0], [1, 0], [0, 1], [0, -1]]
sides = [[0, n/2], [n-1, n/2], [n/2, n-1], [n/2, 0]]
r=0..3
m=0...n

rooms.map{
    |room|
    mund = fixed_rooms[room]
    graph = Hash.new []
    m.map{|y|m.map{|x|
        if mund[y][x] == "#" then next end
        r.map{|j|
            ny, nx = y + dirs[j][0], x + dirs[j][1]
            if ny < 0 || nx < 0 || nx >= n || ny >= n || mund[ny][nx]=="#" then next end
            graph[[y,x]]|=[[[ny, nx], 1]]
        }
    }}

    r.map{|i|
        y, x = sides[i]
        dist = dijkstra(graph, [y, x])
        r.map{|j|prev_distances[[room, i, j]] ||= dist[[sides[j][0], sides[j][1]]] || (1.0/0)}
    }
}

(1..9).map{
    |rec_i|
    cur_distances = {}

    rooms.map{
        |room|
        rec_room = recursive_rooms[room]
        graph = Hash.new []
        m.map{|y|m.map{|x|r.map{|i|r.map{|j|
            if i == j then next end
            if j == i ^ 1 then
                ny, nx = y, x
                ny -= 1 if i == 0
                ny += 1 if i == 1
                nx += 1 if i == 2
                nx -= 1 if i == 3
                if !(ny < 0 || nx < 0 || nx >= n || ny >= n) then
                    graph[[y,x,i]]|=[[[ny, nx, j], 1]]
                end
            end
            graph[[y,x,i]]|=[[[y, x, j], prev_distances[[rec_room[y][x], i, j]]]]
        }}}
        }

        r.map{|i|
            y, x = sides[i]
            dist = dijkstra(graph, [y, x, i])
            r.map{|j|cur_distances[[room, i, j]] ||= dist[[sides[j][0], sides[j][1], j]] || (1.0/0)}
        }
    }

    prev_distances = cur_distances.clone()
}

p prev_distances[["T", 3, 2]]