
Objects = {}
local maxEntities = 1000 --3000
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
    --for i=1, #tbl do
    --    if tbl[i] and tbl[i].index == idx then
    --        tbl[i] = nil
    --    end
    --end
    --local orderIndex = GetObjectActualIndex(objIndex, tbl)

    --table.remove(tbl, objIndex)
    for i=1, #tbl do
        if tbl[i].ID == objID then
            table.insert(possibleIDs, objID)
            table.remove(tbl, i)
            break
        end
    end
    --table.remove(tbl, orderIndex)
    --print(orderIndex)
    --UpdateObjectsIndexes()
end
function CheckObjectsIDs(tbl)
    print('\n')
    for v, k in ipairs(tbl) do
        print(v, k, k.ID)
    end
end
function UpdateObjectsIndexes()
    for v, k in ipairs(Objects) do
        k.index = v
    end
end
--[[
function UpdateObjectsZ()
    table.sort(Objects, function (a, b)
        print(a.z, b.z)
        if a.z > b.z and a.z ~= b.z then
            return true
        else
            return false
        end
        
        --return a.z > b.z
    end)
    UpdateObjectsIndexes()
    CheckObjectsIndexes()
end
]]--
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
    -- Calculate sizes of the two subarrays to be merged
    local n1 = mid - left + 1
    local n2 = right - mid

    -- Create temp tables (Lua's equivalent of Python's temp arrays)
    local L = {}
    local R = {}

    -- Copy data to temp tables
    -- Python: for i in range(n1): L[i] = arr[left + i] (i=0 to n1-1)
    -- Lua:    for i = 1, n1:      L[i] = arr[left + i - 1]
    for i = 1, n1 do
        L[i] = arr[left + i - 1]
    end
    -- Python: for j in range(n2): R[j] = arr[mid + 1 + j] (j=0 to n2-1)
    -- Lua:    for j = 1, n2:      R[j] = arr[mid + j]
    for j = 1, n2 do
        R[j] = arr[mid + j]
    end

    -- Merge the temp tables back into arr[left..right]
    
    -- Initial indices of first and second subarrays
    -- Python used i=0, j=0. Lua uses 1-based tables.
    local i = 1
    local j = 1
    -- Initial index of merged subarray
    local k = left

    -- Python: while i < n1 and j < n2
    -- Lua:    while i <= n1 and j <= n2 (since we iterate up to n1/n2)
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

    -- Copy the remaining elements of L{}, if any
    -- Python: while i < n1
    -- Lua:    while i <= n1
    while i <= n1 do
        arr[k] = L[i]
        i = i + 1
        k = k + 1
    end

    -- Copy the remaining elements of R{}, if any
    -- Python: while j < n2
    -- Lua:    while j <= n2
    while j <= n2 do
        arr[k] = R[j]
        j = j + 1
        k = k + 1
    end
end
function MergeSort(arr, left, right)
    if left < right then
        -- Python's // (integer division)
        -- is math.floor(...) in Lua
        local mid = math.floor((left + right) / 2)

        -- Sort first and second halves
        MergeSort(arr, left, mid)
        MergeSort(arr, mid + 1, right)

        -- Merge the sorted halves
        Merge(arr, left, mid, right)
    end
    -- 'arr' is modified in-place, so no return is needed
end
function UpdateObjectsZ()
    --ZInsertionSort()
    MergeSort(Objects, 1, #Objects)
end