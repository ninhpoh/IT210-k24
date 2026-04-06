
package re.ss02.dao;

import re.ss02.model.User;
import java.util.*;

public class UserDao {
    private final List<User> users = new ArrayList<>();

    public UserDao() {
        users.add(new User("staffa", "admin123", "Quản trị"));
        users.add(new User("staffb", "staff123", "Nhân viên"));
    }

    public User checkLogin(String username, String password) {
        for (User u : users) {
            if (u.getUsername().equals(username) && u.getPassword().equals(password)) {
                return u;
            }
        }
        return null;
    }
}