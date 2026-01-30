clear index
for i=1:6
for j =1:27
    if size(rAll(j).(['S' num2str(i)]),1)>0
    index(i,j)=j
    end
end
end

%inter section

for j=1:6
    for j2=1:6
        for j3=1:6
        S(j,j2,j3)=size(intersect(intersect(index(j,:),index(j2,:)),index(j3,:)),2)-1
        end
    end
end