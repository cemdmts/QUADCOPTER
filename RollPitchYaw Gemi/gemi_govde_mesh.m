function gemi_govde_mesh(actor)
% Coordinates in meters, with the existing aft landing deck at z = 0.70.
outline = [-4.5 -1.05; -3.8 -1.55; 2.1 -1.55; 3.55 -0.95; ...
    4.65 0; 3.55 0.95; 2.1 1.55; -3.8 1.55; -4.5 1.05];
[V,N] = prism(outline,-0.7,0.60,0.72);
[V,N] = appendPrism(V,N,[2.35 0],[1.70 1.65],0.60,1.18);
[V,N] = appendPrism(V,N,[2.48 0],[1.25 1.40],1.18,1.56);
[V,N] = appendPrism(V,N,[2.12 0],[0.38 0.48],1.56,1.89);
[V,N] = appendPrism(V,N,[2.70 0],[0.12 0.12],1.56,2.15);
F = reshape(0:size(V,1)-1,3,[]).';
createMesh(actor,V,N,F);
actor.Physics = false;
actor.Color = [0.30 0.39 0.46];
actor.TwoSided = true;
end

function [V,N] = appendPrism(V,N,c,sz,z0,z1)
ring = c + [-1 -1;1 -1;1 1;-1 1].*sz/2;
[v,n] = prism(ring,z0,z1,1);
V = [V;v];
N = [N;n];
end

function [V,N] = prism(ring,z0,z1,taper)
k = size(ring,1);
low = [mean(ring,1)+(ring-mean(ring,1))*taper,z0*ones(k,1)];
top = [ring,z1*ones(k,1)];
points = [low;top];
indices = zeros(4*k-4,3);
for i=1:k
    j=mod(i,k)+1;
    indices(2*i-1,:)=[i,j,j+k];
    indices(2*i,:)=[i,j+k,i+k];
end
for i=2:k-1
    j=2*k+2*(i-2)+1;
    indices(j,:)=[1,i+1,i];
    indices(j+1,:)=[k+1,k+i,k+i+1];
end
idx = reshape(indices.',[],1);
V = points(idx,:);
a=points(indices(:,2),:)-points(indices(:,1),:);
b=points(indices(:,3),:)-points(indices(:,1),:);
normals=cross(a,b,2);
N=repelem(normals./vecnorm(normals,2,2),3,1);
end

