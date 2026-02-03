const { USER } = require("../models/user_model")
const bcrypt = require('bcryptjs')

const signUp = async (req, res) => {
    const { name, email, password, firebase_uid } = req.body
    try {
        const existinguser = await USER.findOne({ email });
        if (existinguser)
            return res.status(400).json({ msg: "Email already exists, try different one" });
        const salt = await bcrypt.genSalt(10);
        const hashedPassword = await bcrypt.hash(password, salt);

        const user = await USER.create({ name, email, password: hashedPassword, firebase_uid });
        res.status(200).json({
            message: 'User registered successfully',
            user: user
        });
    } catch (error) {
        res.status(500).json({
            msg: `Server error at signUp: ${error}`,

        });
    }
}

const signIn = async (req, res) => {
    const { email } = req.body;
    try {
        const userData = await USER.findOne({ email })
        if (!userData)
            return res.status(404).json({ msg: 'No user found' });
        res.status(200).json({ msg: 'User found', user: userData });
    } catch (error) {
        res.status(500).json({ msg: `Server error at sigIn: ${error}` })
    }
}

const updateUser = async (req, res) => {
    const { email, phone } = req.body;

    try {
        const user = await USER.findOneAndUpdate(
            { email },
            { $set: { phone } },
            { new: true }
        );

        if (!user) {
            return res.status(404).json({ msg: 'User not found' });
        }

        res.status(200).json({
            msg: 'User updated successfully',
            user
        });

    } catch (error) {
        res.status(500).json({
            msg: 'Server error at update user',
            error: error.message
        });
    }
};


module.exports = { signUp, signIn, updateUser }