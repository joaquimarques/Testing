
Objects = {}
local maxEntities = 3000 --3000
local possibleIDs = {}
for i=1, maxEntities do
    table.insert(possibleIDs, i)
end

function AddObject(tbl, obj)
    table.insert(tbl, obj)
    --local i = #tbl
    obj.ID = possibleIDs[1]
    table.remove(possibleIDs, 1)
end
function RemoveObject(tbl, objID)
    for i=1, #tbl do
        if tbl[i].ID == objID then
            table.insert(possibleIDs, objID)
            table.remove(tbl, i)
            break
        end
    end
end
function CheckObjectsIDs(tbl)
    print('\n')
    for v, k in ipairs(tbl) do
        print(v, k, k.ID)
    end
end
function UpdateObjectsIndexes(tbl)
    for v, k in ipairs(tbl) do
        k.index = v
    end
end

function ZInsertionSort()
    UpdateObjectsIndexes()
    for v, k in ipairs(Objects) do
        print(v, k)
    end

    for i=2, #Objects do
        local key = Objects[i]
        local j = i - 1

        while j >= 1 and key.z > Objects[j].z do
            Objects[j+1] = Objects[j]
            j = j - 1
        end
        Objects[j+1] = key
    end

    print('\n')
    for v, k in ipairs(Objects) do
        print(v, k)
    end
end
function Merge(arr, left, mid, right)
    local n1 = mid - left + 1
    local n2 = right - mid

    local L = {}
    local R = {}

    for i = 1, n1 do
        L[i] = arr[left + i - 1]
    end
    
    for j = 1, n2 do
        R[j] = arr[mid + j]
    end

    local i = 1
    local j = 1

    local k = left

    while i <= n1 and j <= n2 do
        if L[i].z >= R[j].z then
            arr[k] = L[i]
            i = i + 1
        else
            arr[k] = R[j]
            j = j + 1
        end
        k = k + 1
    end

    while i <= n1 do
        arr[k] = L[i]
        i = i + 1
        k = k + 1
    end

    while j <= n2 do
        arr[k] = R[j]
        j = j + 1
        k = k + 1
    end
end
function MergeSort(arr, left, right)
    if left < right then
        local mid = math.floor((left + right) / 2)

        MergeSort(arr, left, mid)
        MergeSort(arr, mid + 1, right)

        Merge(arr, left, mid, right)
    end
end
function UpdateObjectsZ(tbl)
    --ZInsertionSort()
    MergeSort(tbl, 1, #tbl)
end
function UpdateObjectsZ2(tbl)
    table.sort(tbl, function (a, b)
        if a.z ~= b.z then
            return a.z > b.z
        else
            return a.ID > b.ID
        end
    end)
end