import { getAllUsers } from "@/stores/actions/authActions";
import React, { useEffect } from "react";
import { useDispatch, useSelector } from "react-redux";

import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { Button } from "@/components/ui/button";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { authService } from "@/services/authService";
import { toast } from "sonner";
import { Link } from "react-router-dom";
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogFooter,
} from "@/components/ui/dialog";

import { useState } from "react";

const User = () => {
  const dispatch = useDispatch();
  const users = useSelector((state: any) => state.auth.allUser || []);
  const [openDialog, setOpenDialog] = useState(false);
  const [selectedUser, setSelectedUser] = useState<any>(null);
  const [role, setRole] = useState("user");

  useEffect(() => {
    dispatch(getAllUsers() as any);
  }, [dispatch]);

  console.log(users);

  const formatDate = (dateStr: string) => {
    if (!dateStr) return "";
    const d = new Date(dateStr);
    return d.toLocaleDateString("vi-VN");
  };

  const handleOpenUpdate = (user: any) => {
    setSelectedUser(user);
    setRole(user.role);
    setOpenDialog(true);
  };

  const getAvatar = (avatar: string | null) => {
    if (!avatar) return null;
    if (avatar.startsWith("http")) return avatar;
    return `${import.meta.env.VITE_SERVER_API}${avatar}`;
  };

  const handleDeleteUser = async (id: number) => {
    try {
      await authService.deleteUser(id);
      dispatch(getAllUsers() as any);
      toast.success("Xóa user thành công");
    } catch (err) {
      toast.error("Xóa user thất bại");
    }
  };

  const handleUpdateRole = async () => {
    try {
      const formData = new FormData();
      formData.append("role", role);

      await authService.updateProfile(selectedUser.id, formData);

      toast.success("Cập nhật quyền thành công!");
      setOpenDialog(false);
      dispatch(getAllUsers() as any);
    } catch (err) {
      toast.error("Cập nhật quyền thất bại");
    }
  };

  return (
    <div className="p-4">
      <div className="w-full mb-3 flex justify-between">
        <h2 className="text-xl font-semibold">Danh sách Users</h2>
        <Link to={"/admin/lock-user"}>
          <Button>Tài khoản đã khóa</Button>
        </Link>
      </div>

      <div className="rounded-xl border shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <Table className="min-w-[1100px]">
            <TableHeader>
              <TableRow className="bg-muted/40">
                <TableHead>ID</TableHead>
                <TableHead>User</TableHead>
                <TableHead>Email</TableHead>
                <TableHead>Role</TableHead>
                <TableHead>Ngày tạo</TableHead>
                <TableHead>Ngày cập nhật</TableHead>
                <TableHead className="text-center">Thao tác</TableHead>
              </TableRow>
            </TableHeader>

            <TableBody>
              {users.length > 0 ? (
                users.map((user: any) => (
                  <TableRow key={user.id} className="hover:bg-muted/20">
                    <TableCell>{user.id}</TableCell>

                    {/* User info */}
                    <TableCell>
                      <div className="flex items-center gap-3">
                        <Avatar className="h-10 w-10">
                          <AvatarImage src={getAvatar(user.avatar) || ""} />
                          <AvatarFallback>
                            {user.name?.charAt(0)?.toUpperCase() || "U"}
                          </AvatarFallback>
                        </Avatar>

                        <span className="font-medium">{user.name}</span>
                      </div>
                    </TableCell>

                    <TableCell>{user.email}</TableCell>

                    <TableCell>
                      <span
                        className={`px-2 py-1 rounded-md text-sm ${
                          user.role === "admin"
                            ? "bg-red-200 text-red-700"
                            : "bg-blue-200 text-blue-700"
                        }`}
                      >
                        {user.role}
                      </span>
                    </TableCell>

                    <TableCell>{formatDate(user.created_at)}</TableCell>
                    <TableCell>{formatDate(user.updated_at)}</TableCell>

                    <TableCell>
                      <div className="flex justify-center gap-2">
                        <Button
                          variant="outline"
                          size="sm"
                          onClick={() => handleOpenUpdate(user)}
                        >
                          Update
                        </Button>

                        <Button
                          variant="destructive"
                          size="sm"
                          onClick={() => handleDeleteUser(user.id)}
                        >
                          Delete
                        </Button>
                      </div>
                    </TableCell>
                  </TableRow>
                ))
              ) : (
                <TableRow>
                  <TableCell colSpan={7} className="text-center h-24">
                    No users found.
                  </TableCell>
                </TableRow>
              )}
            </TableBody>
          </Table>
        </div>
      </div>
      <Dialog open={openDialog} onOpenChange={setOpenDialog}>
        <DialogContent className="max-w-md">
          <DialogHeader>
            <DialogTitle>Cập nhật quyền User</DialogTitle>
          </DialogHeader>

          {selectedUser && (
            <div className="space-y-4 mt-2">
              <div>
                <p className="text-sm text-gray-500">Tên user</p>
                <p className="font-medium">{selectedUser.name}</p>
              </div>
              <div>
                <label className="text-sm text-gray-500 mb-1 block">
                  Quyền
                </label>

                <select
                  className="w-full border rounded-md px-3 py-2"
                  value={role}
                  onChange={(e) => setRole(e.target.value)}
                >
                  <option value="user">User</option>
                  <option value="admin">Admin</option>
                </select>
              </div>
            </div>
          )}

          <DialogFooter className="mt-4">
            <Button variant="outline" onClick={() => setOpenDialog(false)}>
              Hủy
            </Button>

            <Button onClick={handleUpdateRole}>Lưu thay đổi</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </div>
  );
};

export default User;
