import { defineStore } from "pinia";
import { ref } from "vue";

export const useUserStore = defineStore("user", () => {
  const token = ref(localStorage.getItem("token") || "");
  const userInfo = ref({
    username: "admin",
    role: "系统管理员",
  });

  const setToken = (newToken: string) => {
    token.value = newToken;
    localStorage.setItem("token", newToken);
  };

  const logout = () => {
    token.value = "";
    localStorage.removeItem("token");
  };

  return { token, userInfo, setToken, logout };
});
