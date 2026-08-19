package com.library.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.library.dao.Bookcopiesdao;
import com.library.dto.BookCopies;
import com.library.utility.Connector;

public class BookcopiesdaoImp implements Bookcopiesdao {

    private Connection con;

    public BookcopiesdaoImp() {
        this.con = Connector.getConnection();
    }

    @Override
    public int addbookcopies(BookCopies bc) {

        String query = "insert into book_copies values(0,?,?,?)";
        int i = 0;

        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, bc.getBookId());
            ps.setString(2, bc.getLocation());
            ps.setString(3, bc.getStatus());

            i = ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return i;
    }

    @Override
    public int updatebookcopies(BookCopies bc) {

        String query = "update book_copies set book_id=?, location=?, status=? where copy_id=?";
        int i = 0;

        try {
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, bc.getBookId());
            ps.setString(2, bc.getLocation());
            ps.setString(3, bc.getStatus());
            ps.setInt(4, bc.getCopyId());

            i = ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return i;
    }

    @Override
    public int deletebookcopies(Integer copyId) {

        String query = "delete from book_copies where copy_id=?";
        int i = 0;

        try {
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, copyId);

            i = ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return i;
    }

    @Override
    public List<BookCopies> getallbookcopies() {

        String query = "select * from book_copies";

        List<BookCopies> bclist = new ArrayList<BookCopies>();
        BookCopies bc = null;

        try {

            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                bc = new BookCopies();
                bc.setCopyId(rs.getInt("copy_id"));
                bc.setBookId(rs.getInt("book_id"));
                bc.setLocation(rs.getString("location"));
                bc.setStatus(rs.getString("status"));

                bclist.add(bc);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bclist;
    }

    @Override
    public BookCopies getbybookid(Integer bookId) {

        String query = "select * from book_copies where book_id=?";

        BookCopies bc = null;

        try {

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, bookId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                bc = new BookCopies();

                bc.setCopyId(rs.getInt("copy_id"));
                bc.setBookId(rs.getInt("book_id"));
                bc.setLocation(rs.getString("location"));
                bc.setStatus(rs.getString("status"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bc;
    }

	@Override
	public int getAvailableBookCopiesCount() {
		int count = 0;

	    String query = "select count(*) from book_copies where status = ?";

	    try {
	        PreparedStatement ps = con.prepareStatement(query);
	        ps.setString(1, "Available");
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return count;
	}
}